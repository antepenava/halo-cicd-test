-- liquibase formatted sql
-- changeset HALO:1764328945176 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_message_result_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_message_result_pk.sql:null:ffe2dd365189d69f55b7d80edc2a7ccae4dec0d7:create

create sequence halo.seq_mpd_message_result_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

