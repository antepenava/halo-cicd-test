-- liquibase formatted sql
-- changeset HALO:1764328936333 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hierarchy_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hierarchy_delete_log_pk.sql:null:461fba9ad55d74829720f95fa3cf214ce53cf4ba:create

create sequence halo.seq_meddra_seq_hierarchy_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

