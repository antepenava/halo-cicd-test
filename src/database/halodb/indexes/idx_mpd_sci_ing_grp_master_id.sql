create index halodb.idx_mpd_sci_ing_grp_master_id on
    halodb.mpd_sci_ing_grp (
        master_id
    );


-- sqlcl_snapshot {"hash":"4c650ef7b5edb2572968f51a1c2b5cdcd4eb4e70","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}