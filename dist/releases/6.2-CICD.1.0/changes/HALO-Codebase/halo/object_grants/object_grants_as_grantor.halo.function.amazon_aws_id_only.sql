-- liquibase formatted sql
-- changeset HALO:1764324613936 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.function.amazon_aws_id_only.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.function.amazon_aws_id_only.sql:null:223c59dc52105e8d5df015b7b6c152a171061f75:create

grant execute on halo.amazon_aws_id_only to halodb;

-- grant execute on halo.amazon_aws_id_only to insiferoot;

-- grant execute on halo.amazon_aws_id_only to utplsql3;

