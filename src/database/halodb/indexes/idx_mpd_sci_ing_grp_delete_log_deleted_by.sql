create index halodb.idx_mpd_sci_ing_grp_delete_log_deleted_by on
    halodb.mpd_sci_ing_grp_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"85ba676e90ef0a980c5dffa0b2dd1c6d4ae6e0aa","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}