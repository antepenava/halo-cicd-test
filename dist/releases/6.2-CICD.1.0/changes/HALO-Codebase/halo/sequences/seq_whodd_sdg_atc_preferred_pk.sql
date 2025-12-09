-- liquibase formatted sql
-- changeset HALO:1764328958325 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_atc_preferred_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_atc_preferred_pk.sql:null:80c79394410d2d95e23cce90cdca245ba4a06327:create

create sequence halo.seq_whodd_sdg_atc_preferred_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

