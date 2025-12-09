-- liquibase formatted sql
-- changeset HALO:1764328934141 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_idf_formulation_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_idf_formulation_delete_log_pk.sql:null:4f72b109da08bb8bdc07d4fb2eb38b31a19ab894:create

create sequence halo.seq_idf_formulation_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

