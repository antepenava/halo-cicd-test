-- liquibase formatted sql
-- changeset HALO:1764328986126 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_intl_ord.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_intl_ord.sql:null:9e319844760b92492edc31408bcad8fdd15f7048:create

create or replace editionable synonym halo.meddra_seq_intl_ord for halodb.vw_meddra_seq_intl_ord;

