-- liquibase formatted sql
-- changeset HALO:1764328930608 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_crossref_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_crossref_temp_audit_pk.sql:null:5c6135ab39bb73b4ce34447936f004803be4b639:create

create sequence halo.seq_gom_process_crossref_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

