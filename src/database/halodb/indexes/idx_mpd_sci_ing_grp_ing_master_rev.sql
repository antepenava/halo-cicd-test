create index halodb.idx_mpd_sci_ing_grp_ing_master_rev on
    halodb.mpd_sci_ing_grp_ing (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"cfa2178a4813316ec6e4aa11765f45030b6357ce","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_ING_MASTER_REV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_ING_MASTER_REV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}