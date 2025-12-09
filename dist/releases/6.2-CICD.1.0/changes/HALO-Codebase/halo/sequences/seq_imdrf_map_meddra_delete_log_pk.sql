-- liquibase formatted sql
-- changeset HALO:1764328934533 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_imdrf_map_meddra_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_imdrf_map_meddra_delete_log_pk.sql:null:aa7a176dddc3b5b925b38a0a1720072ed37a69d9:create

create sequence halo.seq_imdrf_map_meddra_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

