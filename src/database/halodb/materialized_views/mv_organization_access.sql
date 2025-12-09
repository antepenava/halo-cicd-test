create materialized view halodb.mv_organization_access (
    parent_orgentity_id,
    child_orgentity_id,
    parent_orgentity_revision,
    child_orgentity_revision,
    entity_id
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        view_organization_access;


-- sqlcl_snapshot {"hash":"c2d805088b8046908f68c79cac15c3e620dc9cd6","type":"MATERIALIZED_VIEW","name":"MV_ORGANIZATION_ACCESS","schemaName":"HALODB","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MV_ORGANIZATION_ACCESS</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>PARENT_ORGENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CHILD_ORGENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>PARENT_ORGENTITY_REVISION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CHILD_ORGENTITY_REVISION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}