-- liquibase formatted sql
-- changeset HALO:1764328949164 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_source_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_source_pk.sql:null:99b29773ba2e7c883bd36c595e686bae8b61ec33:create

create sequence halo.seq_mpd_st_source_pk minvalue 3 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

