create sequence halo.trend_batch_seq minvalue 10000 maxvalue 999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"8e7c87f2c8c4aceaa2269fed46da10d3bed7b854","type":"SEQUENCE","name":"TREND_BATCH_SEQ","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>TREND_BATCH_SEQ</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>10000</MINVALUE>\n   <MAXVALUE>999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}