-- liquibase formatted sql
-- changeset HALO:1764328922007 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gmdn_ct_hierarchy_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gmdn_ct_hierarchy_pk.sql:null:17ad64ecb5b0f1f3465d2cc180b398d5536db2a6:create

create sequence halo.seq_gmdn_ct_hierarchy_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

