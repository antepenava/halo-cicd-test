-- liquibase formatted sql
-- changeset HALO:1764328945513 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_field_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_field_pk.sql:null:eac4d775b93c7cbdfde1e94c5dfe133fafbeffa2:create

create sequence halo.seq_mpd_mp_field_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

