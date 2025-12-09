-- liquibase formatted sql
-- changeset HALO:1764328931599 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rca_capa_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rca_capa_delete_log_pk.sql:null:3a86fede677090d553463b634cefc7d3b2fab648:create

create sequence halo.seq_gom_rca_capa_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

