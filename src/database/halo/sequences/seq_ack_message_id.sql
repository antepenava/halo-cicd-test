create sequence halo.seq_ack_message_id minvalue 100100000 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"0b03020cdd3349798dd69ad83134d2643b628ddb","type":"SEQUENCE","name":"SEQ_ACK_MESSAGE_ID","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>SEQ_ACK_MESSAGE_ID</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>100100000</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}