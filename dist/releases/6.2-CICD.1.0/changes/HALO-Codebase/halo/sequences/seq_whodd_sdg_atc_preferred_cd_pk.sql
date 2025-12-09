-- liquibase formatted sql
-- changeset HALO:1764328958189 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_atc_preferred_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_atc_preferred_cd_pk.sql:null:3577cffd72d330cf28eecf111085389f0e4198d2:create

create sequence halo.seq_whodd_sdg_atc_preferred_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

