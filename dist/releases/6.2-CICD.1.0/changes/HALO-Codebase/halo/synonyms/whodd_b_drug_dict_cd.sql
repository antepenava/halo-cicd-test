-- liquibase formatted sql
-- changeset HALO:1764329003130 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_drug_dict_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_drug_dict_cd.sql:null:060d783a1d055e23f3913df142c9068bb65bb30d:create

create or replace editionable synonym halo.whodd_b_drug_dict_cd for halodb.vw_whodd_b_drug_dict_cd;

