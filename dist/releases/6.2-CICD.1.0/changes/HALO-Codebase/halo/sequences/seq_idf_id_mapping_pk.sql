-- liquibase formatted sql
-- changeset HALO:1764328934308 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_id_mapping_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_id_mapping_pk.sql:null:51f692e951cae9ab74dec838a2739aea086b2efc:create

create sequence halo.seq_idf_id_mapping_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

