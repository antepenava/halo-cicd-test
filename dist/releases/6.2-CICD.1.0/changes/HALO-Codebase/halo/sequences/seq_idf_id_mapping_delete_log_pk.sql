-- liquibase formatted sql
-- changeset HALO:1764328934254 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_id_mapping_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_id_mapping_delete_log_pk.sql:null:8a7aee520b3043423d6a4d3c451e01efd554e9f4:create

create sequence halo.seq_idf_id_mapping_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

