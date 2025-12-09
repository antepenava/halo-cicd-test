-- liquibase formatted sql
-- changeset HALO:1764329003673 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_link_korea_mpid_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_link_korea_mpid_cd.sql:null:dfa2d3aab2fa98e7a12a0c5e8007536204f01bb4:create

create or replace editionable synonym halo.whodd_b_link_korea_mpid_cd for halodb.vw_whodd_b_link_korea_mpid_cd;

