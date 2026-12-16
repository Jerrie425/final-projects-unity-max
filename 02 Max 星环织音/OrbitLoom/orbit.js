// Orbit Loom / 星环织音. One jsui, eight outlets.
// 0..2 : indexed voices (inner to outer); 3 : step interval (ms).
// 4 : run; 5 : enable DSP; 6 : gain envelope; 7 : silence before fresh attack.
autowatch = 0;
inlets = 1;
outlets = 8;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var bankStart = [0,5,13];
var pitches = [[38,41,43,45,48],[57,60,62,65,67,69,72,74],[69,72,74,77,79,81,84,86]];
// Each measure combines a bass pattern with a pair of answering motifs.
// Entries are sample indices within the lane, not frequencies.
var motif = [
    [[0,0,3,0,0,3,0,3,0,0,3,2,0,2,3,0],[4,4,2,4,4,4,2,2,4,4,2,2,4,2,1,2],
     [2,2,0,2,2,0,2,2,2,0,2,0,2,0,2,0],[3,3,0,3,3,3,0,3,3,3,0,2,3,2,0,3]],
    [[2,3,5,4,3,2,0,1,2,4,5,6,5,3,2,0],[1,4,5,4,3,1,2,4,5,4,1,2,3,4,5,4],
     [2,4,5,6,7,5,4,3,2,4,1,2,4,3,2,1],[0,2,3,5,4,3,2,0,1,2,5,4,3,2,1,0]],
    [[5,7,5,4,3,2,1,2,3,4,5,7,5,4,3,2],[4,3,2,4,5,4,1,2,4,5,6,5,4,3,2,1],
     [2,4,6,5,4,2,4,5,6,5,4,2,1,2,4,3],[0,2,5,4,3,2,0,1,2,1,0,2,3,2,1,0]]
];
var seeds = [
    ['1000001010000000','0010100100100100','1000000001000010'],
    ['1001000010010010','0010010100101010','0000100001000100'],
    ['1000100010001000','1100101001100101','0010001000100110'],
    ['0000000000000000','0000000000000000','0000000000000000']
];
var names=['低音','拨弦','钟音'], english=['BASS','PLUCK','BELL'];
var scenes=['拂晓','潮汐','日食','空白'], enScenes=['DAWN','TIDE','ECLIPSE','BLANK'];
var states=[], muted=[0,0,0];
var scene=0, step=-1, bar=0, running=0, bpm=90, volume=78;
var lastHit=[-1e7,-1e7,-1e7], lastNote=['','',''], lastStep=[-1,-1,-1];
var tickTime=0, hover='', held='', msg='', msgTime=-1e7, confirmTime=-1e7;
var W=1120, H=630, cx=298, cy=330, radii=[104,158,212], tau=2*Math.PI;
var colors=['#ff9963','#66e7c2','#c1a5ff'];
var base='#0d111c', paper='#f6f6ee', mist='#aeb8c9', grid='#303849', ink='#171f2e';
var cn=(max.os==='windows')?'Microsoft YaHei':'Hiragino Sans GB';
var mono=(max.os==='windows')?'Consolas':'Menlo';
var g=mgraphics;
function now(){return new Date().getTime();}
function setup(i) {
    var s={bits:[],offset:[0,0,0]};
    for(var k=0;k<3;k++)s.bits.push(seeds[i][k].split(''));
    states[i]=s;
}
for(var init=0;init<4;init++)setup(init);
function mod(n,d){return ((n%d)+d)%d;}
function pad(n){return (n<10?'0':'')+n;}
function note(n){return ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'][n%12]+(Math.floor(n/12)-1);}
function source(k,j){return mod(j-states[scene].offset[k],16);}
function pitch(k,j){return motif[k][Math.max(0,bar)][source(k,j)];}
function active(k,j){return states[scene].bits[k][source(k,j)]==='1';}
function interval(){return 15000/bpm;}
// Allow for more simultaneous tails as a user fills the grid.
// A fully populated 48-note bar gets roughly 6.7 dB of extra headroom.
function mixTrim(){
    var count=0;
    for(var k=0;k<3;k++)if(!muted[k]){
        for(var j=0;j<16;j++)if(active(k,j))count++;
    }
    return count<=16?1:Math.pow(16/count,.7);
}
function gain(ms){outlet(6, [running?volume/100*mixTrim():0,ms]);}
function hint(t){msg=t;msgTime=now();}
function bang(){
    if(!running)return;
    tickTime=now();
    step=(step+1)%16;
    if(step===0)bar=(bar+1)%4;
    for(var k=0;k<3;k++){
        if(muted[k] || !active(k,step))continue;
        var idx=pitch(k,step), a=2000*(bankStart[k]+idx);
        // Each step has an independent player. Even at 120 BPM a full
        // revolution takes 2 s, so no articulation is cut by its successor.
        outlet(k,[step,'start',a,a+1990,1990]);
        lastHit[k]=tickTime;
        lastStep[k]=step;
        lastNote[k]=note(pitches[k][idx]);
    }
    g.redraw();
}
var lastDraw=-1e7;
function frame(){
    // The audio scheduler remains independent of the animation refresh.
    if(running || now()-lastDraw>=190)g.redraw();
}
function transport(){
    if(running){
        running=0;
        outlet(4,0);
        gain(120);
        step=-1;bar=0;lastNote=['','',''];lastHit=[-1e7,-1e7,-1e7];
    }else{
        outlet(7,'bang');
        outlet(5,'start');
        outlet(3,interval());
        step=-1;bar=-1;
        running=1;
        gain(22);
        outlet(4,1);
    }
    msgTime=-1e7;
}
function at(a,r){return [cx+r*Math.sin(a),cy-r*Math.cos(a)];}
function point(k,j){return at(j*tau/16,radii[k]);}
function zone(x,y){
    if(y>=19 && y<=64){
        if(x>=613 && x<=747)return 'play';
        if(x>=773 && x<=812)return 'slow';
        if(x>=894 && x<=933)return 'fast';
        if(x>=976 && x<=1095)return 'vol';
    }
    var k,j,p,yy;
    if(x<590){
        for(k=0;k<3;k++)for(j=0;j<16;j++){
            p=point(k,j);
            if(Math.pow(p[0]-x,2)+Math.pow(p[1]-y,2)<=18*18)return 'n'+k+'_'+j;
        }
    }
    for(k=0;k<3;k++){
        yy=162+(2-k)*96;
        if(y>=yy-19 && y<=yy+22){
            if(x>=613 && x<680)return 'm'+k;
            if(x>=1001 && x<1048)return 'l'+k;
            if(x>=1048 && x<=1090)return 'r'+k;
        }
        if(y>=yy+24 && y<=yy+58 && x>=612 && x<1092)return 'n'+k+'_'+Math.floor((x-612)/30);
    }
    if(x>=612&&x<1092 && y>=475 && y<=544)return 's'+Math.floor((x-612)/120);
    if(x>=982&&x<=1092&&y>=428&&y<=469)return 'reset';
    return '';
}
function setvol(x){
    volume=Math.max(0,Math.min(100,Math.round(100*(x-984)/102)));
    if(running)gain(25);
}
function operate(id,x){
    if(!id)return;
    var cmd=id.charAt(0), k=Number(id.charAt(1)),s=states[scene],j;
    var before=mixTrim();
    if(id!=='reset')confirmTime=-1e7;
    if(id==='play')transport();
    else if(id==='slow'||id==='fast'){
        bpm=Math.max(60,Math.min(120,bpm+(id==='slow'?-5:5)));
        outlet(3,interval());
        hint('当前速度  '+bpm+' BPM     /     每步 '+Math.round(interval())+' 毫秒');
    }else if(id==='vol')setvol(x);
    else if(id==='reset'){
        if(now()-confirmTime<2600){
            setup(scene);
            muted=[0,0,0];confirmTime=-1e7;
            hint('已还原「'+scenes[scene]+'」的初始图案与音轨');
        }else{
            confirmTime=now();
            hint('再次点击还原，放弃本图案的修改');
        }
    }else if(cmd==='s'){
        scene=k;
        hint('切换到「'+scenes[scene]+'」    /    切换图案会保留本次编辑');
    }else if(cmd==='m'){
        muted[k]=1-muted[k];
        hint(names[k]+(muted[k]?'已静音，保留余响':'已恢复'));
    }else if(cmd==='l'||cmd==='r'){
        s.offset[k]=mod(s.offset[k]+(cmd==='r'?1:-1),16);
        hint(names[k]+'整体'+(cmd==='r'?'后移':'前移')+'一步，保留音符之间的间隔');
    }else if(cmd==='n'){
        j=Number(id.slice(3));
        s.bits[k][source(k,j)]=active(k,j)?'0':'1';
        hint(names[k]+'     /     第 '+pad(j+1)+' 步'+(active(k,j)?'  已点亮':'  已熄灭')+(muted[k]?'     /     音轨处于静音':''));
    }
    if(running && mixTrim()!==before)gain(35);
}
function onidle(x,y){var h=zone(x,y);if(hover!==h){hover=h;g.redraw();}}
function onidleout(){hover='';g.redraw();}
function onclick(x,y){held=hover=zone(x,y);operate(held,x);g.redraw();}
function ondrag(x,y,button){
    if(held==='vol')setvol(x);
    if(!button)held='';
    onidle(x,y);g.redraw();
}
function tip(){
    var cmd=hover.charAt(0), k=Number(hover.charAt(1)), t=now();
    if(t-msgTime<1700)return msg;
    if(hover==='play')return running?'停止播放并回到第一步，保留当前图案':'开始播放，指针从正上方顺时针扫过 16 步';
    if(hover==='fast'||hover==='slow')return '每次调整 5 BPM，范围为 60 至 120 BPM';
    if(hover==='vol')return '拖动调节总音量     /     '+volume+'%';
    if(hover==='reset')return '连续点击两次，还原当前图案';
    if(cmd==='n'){
        var j=Number(hover.slice(3));
        return names[k]+'   /   第 '+pad(j+1)+' 步   /   '+note(pitches[k][pitch(k,j)])+'    点击'+(active(k,j)?'熄灭':'点亮');
    }
    if(cmd==='m')return '点击'+(muted[k]?'恢复':'静音')+names[k]+'声部';
    if(cmd==='l'||cmd==='r')return '将'+names[k]+'声部整体'+(cmd==='r'?'后移':'前移')+'一步';
    if(cmd==='s')return '选择「'+scenes[k]+'」    /    切换时保留各自的图案';
    if(volume===0)return '主音量为零，请向右拖动右上方的滑块';
    if(!running)return '点击「演奏」开始，再点击环上的星点改写旋律';
    return '点击星点或右侧色块开关音符，点击声部开关分别试听';
}

// The panel is drawn in absolute jsui pixels; both views are 1120 by 630.
var rgbCache={};
function rgb(c){
    if(!rgbCache[c])rgbCache[c]=[parseInt(c.substr(1,2),16)/255,parseInt(c.substr(3,2),16)/255,parseInt(c.substr(5,2),16)/255];
    return rgbCache[c];
}
function color(c,a){
    var v=rgb(c);
    g.set_source_rgba(v[0],v[1],v[2],a===undefined?1:Math.max(0,Math.min(1,a)));
}
function rect(x,y,w,h,c,a,r){
    color(c,a);
    if(r)g.rectangle_rounded(x,y,w,h,2*r,2*r);else g.rectangle(x,y,w,h);
    g.fill();
}
function dot(x,y,r,c,a){
    color(c,a);g.ellipse(x-r,y-r,r*2,r*2);g.fill();
}
function ring(x,y,r,c,a,w){
    color(c,a);g.set_line_width(w||1);g.ellipse(x-r,y-r,r*2,r*2);g.stroke();
}
function line(x,y,u,v,c,a,w){
    color(c,a);g.set_line_width(w||1);g.move_to(x,y);g.line_to(u,v);g.stroke();
}
function link(p,q,c,a,w){line(p[0],p[1],q[0],q[1],c,a,w);}
function glow(x,y,r,c,a){
    var pat=g.pattern_create_radial(x,y,0,x,y,r),v=rgb(c);
    pat.add_color_stop_rgba(0,v[0],v[1],v[2],a);
    pat.add_color_stop_rgba(.45,v[0],v[1],v[2],.33*a);
    pat.add_color_stop_rgba(1,v[0],v[1],v[2],0);
    g.set_source(pat);g.rectangle(x-r,y-r,2*r,2*r);g.fill();
}
function label(s,x,y,size,c,align,f,bold,a){
    color(c,a);
    if(bold)g.select_font_face(f||'Arial','bold');else g.select_font_face(f||'Arial');
    g.set_font_size(size);
    if(align)x-=g.text_measure(s)[0]*align;
    g.move_to(x,y);g.show_text(s);
    g.fill();
}
function sparkle(x,y,r,c,alpha){
    color(c,alpha);g.move_to(x,y-r);
    for(var j=1;j<8;j++){
        var a=j*tau/8,b=j%2?r*.286:r;
        g.line_to(x+b*Math.sin(a),y-b*Math.cos(a));
    }
    g.close_path();g.fill();
}
function caret(x,y,s,c){
    line(x-s*3,y-5,x+s*3,y,c,1,1.6);
    line(x-s*3,y+5,x+s*3,y,c,1,1.6);
}
function drawTitle(){
    // Three offset orbits serve as the mark.
    for(var k=0;k<3;k++)ring(41+k*8,41,13,colors[k],.95,1.55);
    dot(49,41,3.7,paper);
    label('ORBIT LOOM',86,49,24,paper,0,'Arial',1);
    label('星环织音',258,48,18,paper,0,cn);
    rect(612,19,136,45,hover==='play'?colors[1]:paper,1,8);
    if(running)rect(645,35,13,13,base,1,1.8);
    else {
        color(base);g.move_to(646,33);g.line_to(659,41.5);g.line_to(646,50);g.close_path();g.fill();
    }
    label(running?'停止':'演奏',689,48,17,base,.5,cn,1);
    rect(774,19,159,45,grid,.69,8);
    if(hover==='fast'||hover==='slow')rect(hover==='fast'?894:774,19,39,45,mist,.2,7);
    line(788,41,800,41,paper,1,1.9);
    line(907,41,919,41,paper,1,1.9);line(913,35,913,47,paper,1,1.9);
    label(''+bpm,849,48,20,paper,1,mono,1);label('BPM',855,46,12,mist,0,mono);
    // Speaker and master fader
    color(mist);g.move_to(950,38);g.line_to(955,38);g.line_to(962,32);g.line_to(962,51);
    g.line_to(955,45);g.line_to(950,45);g.close_path();g.fill();
    if(volume>0){color(mist);g.set_line_width(1.6);g.arc(961,41.5,7,-.8,.8);g.stroke();}
    else{line(965,38,972,45,colors[0],1,2);line(965,45,972,38,colors[0],1,2);}
    rect(984,39.5,102,4,grid,1,2);rect(984,39.5,1.02*volume+.1,4,colors[1],1,2);
    dot(984+1.02*volume,41.5,hover==='vol'?8:6,paper);
}
var specks=[];
for(var si=1;si<250;si++){
    var xx=19+mod(Math.sin(si*123.45)*10000,545),yy=95+mod(Math.cos(4+si*315.26)*10000,466);
    specks.push([xx,yy,.3+mod(Math.sin(si)*33,1.1)]);
}
function drawDial(t){
    var j,k,p,q,a,r,c,y,alpha,lit,hot,pulse;
    var fraction=running?Math.max(0,Math.min(1,(t-tickTime)/interval())):0;
    var hand=(step+fraction)*tau/16;
    glow(cx,cy,275,'#38527e',.34);
    for(j=0;j<specks.length;j++){
        p=specks[j];dot(p[0],p[1],p[2],j%2?paper:colors[2],.275+.16*Math.cos(.00124*t+j));
    }
    for(j=0;j<16;j++){
        a=j*tau/16;
        link(at(a,82),at(a,232),mist,j%4?.105:.28,.8);
        p=at(a,236);
        label(pad(j+1),p[0],p[1]+4,12,j===step?paper:mist,.5,mono,j===step,j%4?.8:1);
    }
    for(j=0;j<128;j++){
        a=j*tau/128;link(at(a,223),at(a,j%8?225:228),mist,j%8?.28:.8,.8);
    }
    for(k=0;k<3;k++){
        r=radii[k];c=colors[k];alpha=muted[k]?.28:1;
        ring(cx,cy,r,c,.45*alpha,1.3);
        ring(cx,cy,r-5,c,.13*alpha,.8);
        // A chord between successive onsets makes the rhythm readable as a shape.
        var poly=[];
        for(j=0;j<16;j++)if(active(k,j))poly.push(point(k,j));
        if(poly.length>1){
            color(c,.036*alpha);g.move_to(poly[0][0],poly[0][1]);
            for(j=1;j<poly.length;j++)g.line_to(poly[j][0],poly[j][1]);
            g.close_path();g.fill();
            for(j=0;j<poly.length;j++)link(poly[j],poly[(j+1)%poly.length],c,.39*alpha,1.05);
        }
    }
    if(running && step>=0){
        for(j=0;j<20;j++){
            a=hand-j*.018;
            link(at(a,68),at(a,218),paper,.047*(1-j/20),3.8);
        }
        link(at(hand,65),at(hand,225),paper,.9,1.6);
        p=at(hand,225);dot(p[0],p[1],3.4,paper);
    }
    for(k=0;k<3;k++){
        r=radii[k];c=colors[k];alpha=muted[k]?.32:1;
        pulse=Math.max(0,1-(t-lastHit[k])/560);
        for(j=0;j<16;j++){
            p=point(k,j);var x=p[0];y=p[1];
            lit=active(k,j);hot=hover==='n'+k+'_'+j;
            if(hot)ring(x,y,16,paper,.89,1.2);
            if(lit){
                glow(x,y,27,c,.46*alpha);
                ring(x,y,11,c,.5*alpha,.85);
                dot(x,y,7.4,c,alpha);
                dot(x,y,3,paper,alpha*.84);
                if(j===lastStep[k] && pulse>0){
                    ring(x,y,11+23*(1-pulse),c,pulse,2);
                    glow(x,y,44,c,pulse*.78);
                    sparkle(x,y,17*pulse+5,paper,pulse);
                }
            }else{
                dot(x,y,6.5,base,1);ring(x,y,6.5,c,.82*alpha,1.55);
                if(j===step)dot(x,y,2.6,paper);
            }
        }
    }
    // The nucleus breathes independently for each timbre.
    dot(cx,cy,70,base,.94);
    for(k=2;k>=0;k--){
        pulse=Math.max(0,1-(t-lastHit[k])/840);
        color(colors[k],.89);g.set_line_width(1.45);
        for(j=0;j<=128;j++){
            a=j*tau/128;
            r=53+6*k+(3+pulse*7)*Math.sin(a*(4+k)+t*.0018+k)+2*Math.sin(a*8-k-t*.00135);
            p=at(a,r);
            if(j===0)g.move_to(p[0],p[1]);else g.line_to(p[0],p[1]);
        }
        g.stroke();
    }
    glow(cx,cy,50,'#6e5fca',.28);
    label(step<0?'01':pad(step+1),cx,cy+6,35,paper,.5,mono,1);
    label('STEP',cx,cy+25,11,mist,.5,mono);
    label('BAR',31,119,12,mist,0,mono);
    label(pad(Math.max(1,bar+1)),30,145,23,paper,0,mono,1);label('/ 04',63,145,12,mist,0,mono);
    for(j=0;j<4;j++)rect(31+15*j,155,11,3,j===Math.max(0,bar)?paper:grid);
    label('D MIN',558,537,14,paper,1,mono);
    label('PENTATONIC',558,553,11,mist,1,mono);
}
function sceneMark(k,x,y,c){
    if(k===0){
        color(c);g.set_line_width(1.65);g.arc(x,y+4,10,Math.PI,tau);g.stroke();
        line(x-14,y+4,x+14,y+4,c,1,1.5);
        for(var i=-2;i<=2;i++){
            var a=i*.56;
            line(x+13*Math.sin(a),y+4-13*Math.cos(a),x+16*Math.sin(a),y+4-16*Math.cos(a),c,1,1.5);
        }
    }
    if(k===1){
        for(var j=-1;j<=1;j++){
            color(c);g.set_line_width(1.4);g.move_to(x-14,y+j*5);
            g.curve_to(x-6,y-8+j*5,x+6,y+8+j*5,x+14,y+j*5);g.stroke();
        }
    }
    if(k===2){ring(x-3,y,9,c,1,1.5);ring(x+3,y,9,c,1,1.5);}
    if(k===3){line(x,y-9,x,y+9,c,1,1.6);line(x-9,y,x+9,y,c,1,1.6);}
}
function panel(t){
    label('声部',614,119,17,paper,0,cn,1);label('TRACKS',662,118,12,mist,0,mono);
    label('相位',1088,118,13,mist,1,cn);
    var k,j,x,y,c,alpha,pulse,hovered,str;
    for(k=2;k>=0;k--){
        y=162+(2-k)*96;c=colors[k];alpha=muted[k]?.35:1;
        pulse=Math.max(0,1-(t-lastHit[k])/480);
        rect(614,y-11,43,22,muted[k]?grid:c,1,11);
        dot(muted[k]?625:646,y,8,muted[k]?mist:base);
        if(hover==='m'+k)ring(muted[k]?625:646,y,11,paper,.8,1.3);
        label(names[k],672,y+6,17,muted[k]?mist:paper,0,cn);
        label(english[k],716,y+5,13,c,0,mono,1,alpha);
        if(lastNote[k] && !muted[k])label(lastNote[k],820,y+5,15,c,.5,mono,1,.48+.52*pulse);
        if(muted[k])label('MUTE',820,y+5,12,mist,.5,mono);
        for(j=0;j<15;j++){
            var amp=1.8+(.2+.8*Math.pow(Math.sin(j*3.92),2))*(1.8+9*pulse);
            line(864+j*4,y-amp,864+j*4,y+amp,c,(.4+.5*pulse)*alpha,2);
        }
        var sh=states[scene].offset[k];if(sh>8)sh-=16;
        label((sh>0?'+':'')+sh,974,y+5,15,sh?c:mist,.5,mono);
        rect(1005,y-16,37,32,hover==='l'+k?grid:ink,1,6);
        rect(1050,y-16,37,32,hover==='r'+k?grid:ink,1,6);
        caret(1023,y,-1,paper);caret(1068,y,1,paper);
        for(j=0;j<16;j++){
            x=615+j*30;
            hovered=hover==='n'+k+'_'+j;
            if(step===j)rect(x-2,y+25,27,28,paper,.95,4);
            rect(x,y+27,23,24,active(k,j)?c:(j%4===0?'#384458':'#242f41'),alpha,3);
            if(step===j)rect(x+1,y+28,21,22,base,1-alpha,3);
            if(hovered)dot(x+11.5,y+39,3,active(k,j)?base:paper);
            else if(!active(k,j)&&j%4===0)dot(x+11.5,y+39,1.8,mist,.65);
        }
    }
    line(614,422,1086,422,grid);
    label('图案',614,456,17,paper,0,cn,1);label('PATTERNS',662,455,12,mist,0,mono);
    label(t-confirmTime<2600?'确认还原':'还原图案',1087,455,14,hover==='reset'?paper:mist,1,cn);
    for(k=0;k<4;k++){
        x=614+120*k; c=k===scene?paper:mist;
        rect(x,475,112,68,k===scene?'#334056':(hover==='s'+k?grid:ink),1,7);
        sceneMark(k,x+23,508,c);
        label(scenes[k],x+46,505,16,c,0,cn);
        label(enScenes[k],x+46,522,10.5,c,0,mono);
        if(k===scene)rect(x+9,540,94,3,colors[1],1,1);
    }
}
function paint(){
    var t=now();
    lastDraw=t;
    rect(0,0,W,H,base);
    drawDial(t);
    rect(0,0,W,82,base);
    line(0,82,W,82,grid);line(584,82,584,577,grid);
    drawTitle();
    panel(t);
    rect(0,577,W,53,'#151e2c');
    sparkle(39,603,10,colors[1],1);
    label(tip(),63,609,15,paper,0,cn);
    label('4 / 4',929,608,14,mist,1,mono);
    line(949,595,949,611,grid);
    label('16 STEPS',1034,608,14,mist,1,mono);
    for(var k=0;k<3;k++)dot(1059+12*k,603,3.45,colors[k],muted[k]?.28:1);
}
