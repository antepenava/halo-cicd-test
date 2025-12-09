-- liquibase formatted sql
-- changeset HALO:1764328943327 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_pmcfpmpf_id_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_pmcfpmpf_id_delete_log_pk.sql:null:108ca2aa226ef9da5e20e2e5fa4e54f11fa7ab9d:create

create sequence halo.seq_mir_pmcfpmpf_id_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

