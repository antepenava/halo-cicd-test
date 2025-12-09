-- liquibase formatted sql
-- changeset HALO:1764328917644 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_master_linked_records_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_master_linked_records_seq.sql:null:81e911afc621275f2dc2a17d767e440ddbbb24af:create

create sequence halo.gom_process_master_linked_records_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

