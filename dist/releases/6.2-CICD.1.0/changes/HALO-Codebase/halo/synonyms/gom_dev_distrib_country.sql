-- liquibase formatted sql
-- changeset HALO:1764328964532 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_distrib_country.sql:null:b4f61d8ab95fe2b06fac164057443d23e7c1fd29:create

create or replace editionable synonym halo.gom_dev_distrib_country for halodb.vw_gom_dev_distrib_country;

