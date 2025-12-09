-- liquibase formatted sql
-- changeset HALO:1764328922598 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_adr_comm_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_adr_comm_import_log_pk.sql:null:05d1852bcdfaf877e3925643a783fe040f969fcc:create

create sequence halo.seq_gom_adr_comm_import_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

