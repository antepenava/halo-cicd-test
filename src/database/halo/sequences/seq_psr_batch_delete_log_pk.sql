create sequence halo.seq_psr_batch_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"fc8a06f9c3c1bdef9c13aa7411f374c9f8b124db","type":"SEQUENCE","name":"SEQ_PSR_BATCH_DELETE_LOG_PK","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>SEQ_PSR_BATCH_DELETE_LOG_PK</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n   <ORDER></ORDER>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}