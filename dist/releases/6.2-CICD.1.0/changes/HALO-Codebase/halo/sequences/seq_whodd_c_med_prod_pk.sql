-- liquibase formatted sql
-- changeset HALO:1764328954455 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_med_prod_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_med_prod_pk.sql:null:8cdb83f0bdbf0102c993582203a6e650816a2926:create

create sequence halo.seq_whodd_c_med_prod_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

