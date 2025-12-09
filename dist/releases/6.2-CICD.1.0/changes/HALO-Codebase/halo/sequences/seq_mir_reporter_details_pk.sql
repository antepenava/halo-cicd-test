-- liquibase formatted sql
-- changeset HALO:1764328943924 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_reporter_details_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_reporter_details_pk.sql:null:c41cdc959799da467672971376900e9cac558c02:create

create sequence halo.seq_mir_reporter_details_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

