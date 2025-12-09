-- liquibase formatted sql
-- changeset HALO:1764328942050 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_initial_reporter_info_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_initial_reporter_info_pk.sql:null:104fdbb26183334fd214245298b0fd9b2fede4fc:create

create sequence halo.seq_mir_initial_reporter_info_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

