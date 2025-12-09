-- liquibase formatted sql
-- changeset HALO:1764328924170 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_data_load_templates_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_data_load_templates_pk.sql:null:8c947603c769a5a0ee4bef3ca2f35e0b3a07954f:create

create sequence halo.seq_gom_data_load_templates_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

