-- liquibase formatted sql
-- changeset HALODB:1764329290298 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_whodd_crt_jp_id_type.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_whodd_crt_jp_id_type.sql:null:99eb660d00061a8c94b8d6f6129b37a6c9c81e7d:create

create materialized view halodb.mv_whodd_crt_jp_id_type (
    id_mapping_type,
    description,
    language_code,
    last_modified_date,
    entity_id,
    seq_num
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        id_mapping_type,
		description,
		language_code,
		last_modified_date,
		entity_id,
        rownum as seq_num
    from
        whodd_crt_jp_id_type wct;
