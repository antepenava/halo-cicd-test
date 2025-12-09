-- liquibase formatted sql
-- changeset HALODB:1764329290170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_whodd_crt_jp_generic_names.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_whodd_crt_jp_generic_names.sql:null:e5e8a891c3a33bbbd88a3675afc4ed8c6c8f597c:create

create materialized view halodb.mv_whodd_crt_jp_generic_names (
    drug_code,
    generic_name,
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
        drug_code,
		generic_name,
		language_code,
		last_modified_date,
		entity_id,
        rownum as seq_num
    from
        whodd_crt_jp_generic_names wcg;

