-- liquibase formatted sql
-- changeset HALO:1764328950243 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_psr_batch_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_psr_batch_pk.sql:null:de256b7dc71be89116bfb14ed8c588a5ccac5d05:create

create sequence halo.seq_psr_batch_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

