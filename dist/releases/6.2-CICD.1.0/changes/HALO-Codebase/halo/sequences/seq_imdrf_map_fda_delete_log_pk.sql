-- liquibase formatted sql
-- changeset HALO:1764328934424 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_map_fda_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_map_fda_delete_log_pk.sql:null:50f276f8f402a0a1be5eea5ca2763a022cde4d81:create

create sequence halo.seq_imdrf_map_fda_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

