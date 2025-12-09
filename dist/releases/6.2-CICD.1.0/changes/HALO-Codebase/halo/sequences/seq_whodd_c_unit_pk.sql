-- liquibase formatted sql
-- changeset HALO:1764328956936 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_pk.sql:null:5d2695a6aa955946798fb0bcf13b2a720c0c6172:create

create sequence halo.seq_whodd_c_unit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

