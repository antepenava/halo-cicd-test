-- liquibase formatted sql
-- changeset HALO:1764328964773 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_mfr_inv_code_choice.sql:null:7e30ca6f1079d5df876f463840dc7eda6c894cd6:create

create or replace editionable synonym halo.gom_dev_mfr_inv_code_choice for halodb.vw_gom_dev_mfr_inv_code_choice;

