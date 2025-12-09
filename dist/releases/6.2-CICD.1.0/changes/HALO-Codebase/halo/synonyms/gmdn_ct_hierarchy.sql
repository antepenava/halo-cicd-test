-- liquibase formatted sql
-- changeset HALO:1764328960780 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gmdn_ct_hierarchy.sql
-- sqlcl_snapshot src/database/halo/synonyms/gmdn_ct_hierarchy.sql:null:5b666f954878596e552f3a4822a4c294c89e82c2:create

create or replace editionable synonym halo.gmdn_ct_hierarchy for halodb.vw_gmdn_ct_hierarchy;

