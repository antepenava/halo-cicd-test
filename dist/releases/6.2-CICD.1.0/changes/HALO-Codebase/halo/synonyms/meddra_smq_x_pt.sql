-- liquibase formatted sql
-- changeset HALO:1764328987124 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_x_pt.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_x_pt.sql:null:c9dfbd90ba9ffb8e2ed15ddc1e6fca03a5a08bfd:create

create or replace editionable synonym halo.meddra_smq_x_pt for halodb.vw_meddra_smq_x_pt;

