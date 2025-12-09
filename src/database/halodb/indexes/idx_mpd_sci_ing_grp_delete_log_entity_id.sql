create index halodb.idx_mpd_sci_ing_grp_delete_log_entity_id on
    halodb.mpd_sci_ing_grp_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1d3d3e80f5f5b6d82f56acac9e929e0b7fa9fc4f","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}