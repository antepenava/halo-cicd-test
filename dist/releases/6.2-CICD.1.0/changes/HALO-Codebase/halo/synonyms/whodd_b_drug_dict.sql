-- liquibase formatted sql
-- changeset HALO:1764329003065 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_drug_dict.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_drug_dict.sql:null:2e77a220273b45a2b99c32c0c61ad9ea1ffa5697:create

create or replace editionable synonym halo.whodd_b_drug_dict for halodb.vw_whodd_b_drug_dict;

