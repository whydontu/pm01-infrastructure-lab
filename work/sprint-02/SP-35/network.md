s2-03, вариант 3.5, servicepro, сервисный участок №5, sp-35

1. топология и адресация
собрала сеть в packet tracer: r1 1941, sw1 2960, pc-eng1, pc-eng2, pc-guest и srv. маска везде /24.
- pc-eng1: 10.35.50.10, шлюз 10.35.50.1, порт sw1 fa0/3, vlan 50;
- pc-eng2: 10.35.50.11, шлюз 10.35.50.1, порт sw1 fa0/5, vlan 50;
- srv: 10.35.60.10, шлюз 10.35.60.1, порт sw1 fa0/7, vlan 60;
- pc-guest: 10.35.70.10, шлюз 10.35.70.1, подключена к r1 gi0/1, без vlan;
- trunk sw1 gi0/1 к r1 gi0/0 (vlan 50, 60);
- r1: gi0/0.50 10.35.50.1, gi0/0.60 10.35.60.1, gi0/1 10.35.70.1.
на srv включила http.

2. vlan и trunk на sw1
создала vlan 50 (eng) и vlan 60 (srv), порты fa0/3 и fa0/5 перевела в access vlan 50, fa0/7 в access vlan 60, gi0/1 сделала trunk с разрешёнными vlan 50,60.

3. проверки до acl
до acl всё работало: инженеры и гость открывали http://10.35.60.10 и пинговали srv; гость пинговал 10.35.50.10, 10.35.50.11 и шлюз 10.35.70.1; инженеры пинговали друг друга.

4. acl на r1
настроила acl 150 на gi0/0.50 in: разрешён tcp к 10.35.60.0/24 eq www, запрещены icmp и остальной ip к 10.35.60.0/24, в конце permit ip any any.
настроила acl 170 на gi0/1 in: разрешён icmp к host 10.35.70.1, запрещён tcp eq www и icmp к 10.35.60.0/24, запрещён ip к 10.35.60.0/24, запрещён icmp и ip к 10.35.50.0/24, в конце permit ip any any.

5. проверки после acl
- pc-eng1 и pc-eng2 открывают http://10.35.60.10, но ping 10.35.60.10 не проходит;
- pc-guest не открывает http://10.35.60.10 и не пингует 10.35.60.10, 10.35.50.10, 10.35.50.11;
- pc-guest пингует свой шлюз 10.35.70.1;
- pc-eng1 и pc-eng2 пингуют друг друга.

6. выводы show с sw1

show vlan brief:
VLAN Name Status Ports
1 default active Fa0/1, Fa0/2, Fa0/4, Fa0/6, Fa0/8-24, Gig0/2
50 ENG active Fa0/3, Fa0/5
60 SRV active Fa0/7

show interfaces trunk:
Port Gig0/1 Mode on Encapsulation 802.1q Status trunking Native vlan 1
Vlans allowed on trunk: 50,60
Vlans allowed and active: 50,60
Vlans in spanning tree forwarding state: 50,60

7. выводы show с r1

show ip interface brief:
Gi0/0 unassigned up/up
Gi0/0.50 10.35.50.1 up/up
Gi0/0.60 10.35.60.1 up/up
Gi0/1 10.35.70.1 up/up

show ip route:
C 10.35.50.0/24 via Gi0/0.50
L 10.35.50.1/32 via Gi0/0.50
C 10.35.60.0/24 via Gi0/0.60
L 10.35.60.1/32 via Gi0/0.60
C 10.35.70.0/24 via Gi0/1
L 10.35.70.1/32 via Gi0/1

show access-lists:
acl 150: permit tcp 10.35.50.0/24 to 10.35.60.0/24 eq www, deny icmp, deny ip, permit ip any any (match: tcp 10, icmp 8)
acl 170: permit icmp to host 10.35.70.1, deny tcp eq www to 10.35.60.0/24, deny icmp to 10.35.60.0/24, deny ip to 10.35.60.0/24, deny icmp to 10.35.50.0/24, deny ip to 10.35.50.0/24, permit ip any any (match: icmp 4, tcp 12, icmp 4, icmp 8)

show ip interface Gi0/0.50: up/up, inbound access list is 150
show ip interface Gi0/1: up/up, inbound access list is 170
