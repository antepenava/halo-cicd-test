create materialized view halodb.mv_gom_process_master (
    master_id,
    master_lastchanged,
    master_createtime,
    master_orgentity_id,
    master_product_id,
    master_study_id,
    master_title,
    master_description,
    master_wf_id,
    master_duedate,
    master_type,
    master_coreprocess,
    master_parent_id,
    master_orgentity_dest_id,
    master_user_id,
    revision,
    current_revision,
    master_workflow_complete,
    master_url,
    master_snippets,
    master_approved_revision,
    master_deactivated,
    master_priority,
    master_priority_override,
    source_system_ref,
    master_created_by,
    master_status,
    master_status_comments,
    last_modified_date,
    master_factorylocked,
    entity_id,
    nullification_reason
) build immediate using index
    refresh force
    on demand
    with primary key
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        master_id,
        master_lastchanged,
        master_createtime,
        master_orgentity_id,
        master_product_id,
        master_study_id,
        master_title,
        master_description,
        master_wf_id,
        master_duedate,
        master_type,
        master_coreprocess,
        master_parent_id,
        master_orgentity_dest_id,
        master_user_id,
        revision,
        current_revision,
        master_workflow_complete,
        master_url,
        master_snippets,
        master_approved_revision,
        master_deactivated,
        master_priority,
        master_priority_override,
        source_system_ref,
        master_created_by,
        master_status,
        master_status_comments,
        last_modified_date,
        master_factorylocked,
        entity_id,
        nullification_reason
    from
        halodb.gom_process_master;


-- sqlcl_snapshot {"hash":"466283758b749e56c96eddcbf467e58906835a15","type":"MATERIALIZED_VIEW","name":"MV_GOM_PROCESS_MASTER","schemaName":"HALODB","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MV_GOM_PROCESS_MASTER</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_LASTCHANGED</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_CREATETIME</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_ORGENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_PRODUCT_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_STUDY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_TITLE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_DESCRIPTION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_WF_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_DUEDATE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_TYPE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_COREPROCESS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_PARENT_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_ORGENTITY_DEST_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_USER_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>REVISION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CURRENT_REVISION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_WORKFLOW_COMPLETE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_URL</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_SNIPPETS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_APPROVED_REVISION</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_DEACTIVATED</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_PRIORITY</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_PRIORITY_OVERRIDE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>SOURCE_SYSTEM_REF</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_CREATED_BY</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_STATUS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_STATUS_COMMENTS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>LAST_MODIFIED_DATE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>MASTER_FACTORYLOCKED</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>ENTITY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>NULLIFICATION_REASON</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <WITH_PRIMARY_KEY></WITH_PRIMARY_KEY>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}