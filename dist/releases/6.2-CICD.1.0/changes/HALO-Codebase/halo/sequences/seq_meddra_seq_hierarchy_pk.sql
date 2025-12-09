-- liquibase formatted sql
-- changeset HALO:1764328936393 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hierarchy_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hierarchy_pk.sql:null:0238b49916a9b253e2e022a6618bcee21b5822cc:create

create sequence halo.seq_meddra_seq_hierarchy_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

