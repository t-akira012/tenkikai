;-------------------------------------------------
[Remap]
x=x
y=y
z=z
a=a
b=b
c=c
s=s

;-------------------------------------------------
[Defaults]
command.time=15

command.buffer.time=1

;-------------------------------------------------
[Command]
name="FF"
command=F,F
time=10

[Command]
name="BB"
command=B,B
time=10

[Command]
name="rush"
command=D,DF,F,a
time=30

[Command]
name="rush_26"
command=D,F,a
time=30

[Command]
name="two_handed_projectile"
command=D,D,a
time=30

[Command]
name="one_handed_projectile"
command=D,D,b
time=30

[Command]
name="bachibachi"
command=D,D,y
time=30

[Command]
name="super_cut_in"
command=D,D,s
time=30

[Command]
name="light_pillar"
command=D,D,x
time=30

;-------------------------------------------------
[Command]
name="recovery"
command=x+y
time=1

[Command]
name="x"
command=x
time=1

[Command]
name="y"
command=y
time=1

[Command]
name="z"
command=z
time=1

[Command]
name="a"
command=a
time=1

[Command]
name="b"
command=b
time=1

[Command]
name="c"
command=c
time=1

[Command]
name="s"
command=s
time=1

;-------------------------------------------------
[Command]
name="holdfwd"
command=/$F
time=1

[Command]
name="holdback"
command=/$B
time=1

[Command]
name="holdup"
command=/$U
time=1

[Command]
name="holddown"
command=/$D
time=1

;-------------------------------------------------

[statedef -1]

;-------------------------------------------------

;; 入力ビット変換

[state ]
type=varset
trigger1=roundstate=2
var(2)=var(2)&-2147483648

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="holdfwd"
var(2)=var(2)|1

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="holdback"
var(2)=var(2)|2

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="holdup"
var(2)=var(2)|4

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="holddown"
var(2)=var(2)|8

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="x"
var(2)=var(2)|16

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="y"
var(2)=var(2)|32

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="z"
var(2)=var(2)|64

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="a"
var(2)=var(2)|128

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="b"
var(2)=var(2)|256

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="c"
var(2)=var(2)|512

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="s"
var(2)=var(2)|1024

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="recovery"
var(2)=var(2)|2048

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="FF"
var(2)=var(2)|4096

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="BB"
var(2)=var(2)|8192

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="rush"
var(2)=var(2)|16384

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="rush_26"
var(2)=var(2)|16384

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="two_handed_projectile"
var(2)=var(2)|32768

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="one_handed_projectile"
var(2)=var(2)|65536

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="bachibachi"
var(2)=var(2)|262144

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="super_cut_in"
var(2)=var(2)|1048576

[state ]
type=varset
triggerall=roundstate=2
trigger1=(var(2)&-2147483648)=0
trigger1=command="light_pillar"
var(2)=var(2)|524288

;; オートメーションの直前行動

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
trigger1=stateno=100||stateno=105||stateno=[110,111]||stateno=300||stateno=1000||stateno=1100||stateno=1200||stateno=1306||stateno=1400||stateno=3000||stateno=4003
var(40)=stateno

;; オートメーションの通常行動と技入力

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=100
triggerall=!numhelper(509000)||(helper(509000),var(7))=0
trigger1=random%20=0
var(2)=var(2)|513

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=105
triggerall=!numhelper(509000)||(helper(509000),var(7))=0
triggerall=(var(2)&512)=0
trigger1=random%20=0
var(2)=var(2)|514

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=300
trigger1=random%20=0
var(2)=var(2)|2048

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=110
trigger1=random%20=0
var(2)=var(2)|4096

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=111
trigger1=random%10=0
var(2)=var(2)|8192

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=1200
trigger1=random%20=0
var(2)=var(2)|16384

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=1000
trigger1=random%20=0
var(2)=var(2)|32768

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=1100
trigger1=random%20=0
var(2)=var(2)|65536

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=1306
trigger1=random%20=0
var(2)=var(2)|262144

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=3000
triggerall=power>=1000
trigger1=random%20=0
var(2)=var(2)|1048576

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=4003
triggerall=!numhelper(511003)||(helper(511003),var(6))=0
trigger1=random%20=0
var(2)=var(2)|64

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=var(40)!=1400
trigger1=random%20=0
var(2)=var(2)|524288

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
triggerall=(var(2)&512)=0
triggerall=pos y<0
trigger1=random%20=0
var(2)=var(2)|ifelse(random%2=0,1,2)

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=alive
triggerall=stateno=0||stateno=20||stateno=[60,61]
trigger1=random%20=0
var(2)=var(2)|ifelse(random%2=0,4,8)

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=stateno=5050
triggerall=alive
triggerall=canrecover
triggerall=vel y>-1
trigger1=random%20=0
var(2)=var(2)|2048

;; 画面横断突進の方向入力

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
trigger1=stateno!=1203
var(43)=-1

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=stateno=1203
triggerall=time=[1,29]
triggerall=var(17)=1
trigger1=var(43)<0
var(43)=random%4

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=stateno=1203
triggerall=time=[1,29]
triggerall=var(17)=1
triggerall=var(15)=0
trigger1=var(43)>0
var(2)=var(2)|ifelse(var(43)=1,1,ifelse(var(43)=2,4,2))

;; 画面横断突進中の操舵

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=stateno=1201
trigger1=random%20=0
var(2)=var(2)|ifelse(random%2=0,4,8)

;; 異形回避の出現領域

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=stateno=300
triggerall=var(7)=1
triggerall=var(6)=0
trigger1=time>1
var(2)=var(2)|ceil(16*(2**(random%6)))

;; 両手光弾の分岐

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=numhelper(509000)>0
triggerall=(helper(509000),var(7))=1
trigger1=(helper(509000),sysvar(2))=2
var(42)=random%3

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=numhelper(509000)>0
triggerall=(helper(509000),var(7))=1
trigger1=(helper(509000),sysvar(2))=2
var(2)=var(2)|ifelse(var(42)=0,128,ifelse(var(42)=1,256,512))

;; 光柱の旋回半径

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=numhelper(511003)>0
triggerall=(helper(511003),var(6))=1
trigger1=(helper(511003),sysvar(2))=2
var(42)=random%3

[state ]
type=varset
triggerall=!ishelper
triggerall=roundstate=2
triggerall=(var(2)&-2147483648)!=0
triggerall=numhelper(511003)>0
triggerall=(helper(511003),var(6))=1
trigger1=(helper(511003),sysvar(2))=2
var(2)=var(2)|ifelse(var(42)=0,16,ifelse(var(42)=1,32,64))

;; 入力ビットによる状態遷移

;; 超必殺技アイキャッチ

[state ]
type=changestate
value=3000
triggerall=roundstate=2
triggerall=power>=1000
triggerall=(var(2)&1048576)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 画面横断突進

[state ]
type=changestate
value=1200
triggerall=roundstate=2
triggerall=(var(2)&16384)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; バチバチ

[state ]
type=changestate
value=1306
triggerall=roundstate=2
triggerall=(numhelper(511003)=0)||(helper(511003),var(6)=0)
triggerall=(var(2)&262144)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 光柱

[state ]
type=changestate
value=1400
triggerall=roundstate=2
triggerall=(numhelper(511003)=0)||(helper(511003),var(6)=0)
triggerall=(var(2)&524288)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 異形回避

[state ]
type=changestate
value=300
triggerall=roundstate=2
triggerall=(numhelper(511003)=0)||(helper(511003),var(6)=0)
triggerall=(var(2)&2048)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 前方高速ダッシュ

[state ]
type=changestate
value=110
triggerall=roundstate=2
triggerall=(var(2)&4096)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 後方高速ダッシュ

[state ]
type=changestate
value=111
triggerall=roundstate=2
triggerall=(var(2)&8192)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 前方近距離ワープ

[state ]
type=changestate
value=100
triggerall=roundstate=2
triggerall=stateno=0
triggerall=pos y>=0
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&1)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x>0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=100
triggerall=roundstate=2
triggerall=stateno=20
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&1)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x>0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=100
triggerall=roundstate=2
triggerall=stateno=60
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&1)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x>0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=100
triggerall=roundstate=2
triggerall=stateno=61
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&1)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x>0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=100
triggerall=roundstate=2
triggerall=stateno=0
triggerall=pos y<0
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&1)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x>0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 後方近距離ワープ

[state ]
type=changestate
value=105
triggerall=roundstate=2
triggerall=stateno=0
triggerall=pos y>=0
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&2)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x<0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=105
triggerall=roundstate=2
triggerall=stateno=20
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&2)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x<0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=105
triggerall=roundstate=2
triggerall=stateno=60
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&2)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x<0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=105
triggerall=roundstate=2
triggerall=stateno=61
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&2)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x<0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=105
triggerall=roundstate=2
triggerall=stateno=0
triggerall=pos y<0
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&512)!=0
triggerall=((var(2)&2)!=0)||(((var(2)&1)=0)&&((var(2)&2)=0)&&(vel x<0))
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; オーラバウンド倍率確認

[state ]
type=changestate
value=4003
triggerall=roundstate=2
triggerall=(numhelper(511003)=0)||(helper(511003),var(6)=0)
triggerall=(var(2)&64)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 汎用両手光弾発出

[state ]
type=changestate
value=1000
triggerall=roundstate=2
triggerall=(var(2)&32768)!=0
triggerall=!numhelper(509000)
triggerall=!numhelper(506000)
triggerall=!numhelper(506001)
triggerall=!numhelper(506002)
triggerall=!numhelper(506003)
triggerall=!numhelper(506004)
triggerall=!numhelper(506005)
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 汎用片手光弾発出

[state ]
type=changestate
value=1100
triggerall=roundstate=2
triggerall=(numhelper(509000)=0)||(helper(509000),var(7)=0)
triggerall=(var(2)&65536)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

;; 空中歩行

[state ]
type=changestate
value=60
triggerall=roundstate=2
triggerall=pos y<0
triggerall=stateno!=60
triggerall=stateno!=110
triggerall=stateno!=111
triggerall=(var(2)&1)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl

[state ]
type=changestate
value=61
triggerall=roundstate=2
triggerall=pos y<0
triggerall=stateno!=61
triggerall=stateno!=110
triggerall=stateno!=111
triggerall=(var(2)&2)!=0
trigger1=(var(2)&-2147483648)!=0
trigger2=(var(2)&-2147483648)=0
trigger2=ctrl
