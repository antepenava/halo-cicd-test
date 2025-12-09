-- liquibase formatted sql
-- changeset HALO:1764329002688 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_atc_classification.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_atc_classification.sql:null:406b179895cdc6c9750cf89b9a3581130907b3a8:create

create or replace editionable synonym halo.whodd_b_atc_classification for halodb.vw_whodd_b_atc_classification;

