Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0667A606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kTAVq2/i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GRdj74Rq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glXHsoJ3;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jSgW+t3t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rY+vzKOl7b7IltdZe8eGEfDxBBoMvhY9g5aVoY8JA7A=; b=kTAVq2/iuXZNBGWhreVNuTAWdQ
	OD7JIHGSSHrwdG08KIUeQXlNt53T1v80KrIpVVYK08/GmUdbhkabhMv2NTE5O0pWqS5rBOXUBSp5A
	dqD0itT/n0a3ruUgRWMvF4MM4faYU3UUxY6Gu4BnU7r5ovvfunxsd8Pn+EmIzBW3NY3NNzmubAwuf
	TKpsl8GAPVad9cvziKcnBKIM0P4LtOS+upAjzThy2G8mNgsagMofEscJtWgKN1B8jCVgDfk0oXMZ9
	xdeqD4fnGnYfBjpSdvcI3rjWgL/9uDStVA1Q8Rq3epvtMBN/8oslbutXSYQFeX0aSSLSqqgOiWwnO
	lNH7GtFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDYJ-0000000BJZz-3DpV;
	Wed, 09 Dec 2026 09:01:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXn-0000000BJRB-1D7i
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:01:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=; b=GRdj74RqEt+xH2D+n53JXwHoOd
	FDDUti6jmR/+GXaDjTqUOX6bOuLXt0LNERChUfuPxH/69Cj9dbfLTE6x19DMciNs8UuTPLpqhsziV
	fsUoSu0lyBY7lOI9fJg0IXyJuy3f0Tt1yGIHnLx+oOBmQE3BzrCh5eNfubBS9mhYISzFvvYXEZInF
	qYy+RTv49QNNzW4r4SXjKfJMR6jQXl2HXkeKkq5CSskY0q5txsrFzNw/HM3bSKpDzgpqg/g7bj0AC
	QYts/QbqHzNLAsm0Of/NGiVU+1G9PpYM2aIVVJQ+MWc5CRoVrJwk3AQTri0M10phc6ZbcZlCRXmBr
	xfi90LJw==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXk-00000000Wwq-0OuF
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:58 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aS1L3334547
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=; b=glXHsoJ319RC/Pzh
	r/XlNyOTV1amyW7JEsRQCnBCtkXcTuuLOubBdaftNypojyuCGFceAMQUM/SvG/fF
	Meuc0g2r8MDgEQfbyIqnAc8VIg+2SbjR+1hdPb1lpAi7ZJS2/qrxilvctgakbO2x
	PgaBDzLM64zhtF7/39St3bxuZqbzojta7fMysUzzuNQD9dkZxoNK2/Qy4qwu7EKE
	9Vx2ywl0pvnhTVpr9NgcgqGImk9rwZeCFuQJwHGsPaUuppPzzZIIZ8nf9T3O4GkA
	9Xsq18HQceSFlpIHEk87Pxvad9MRZ0LwYbvS+gWXrIZy3lTluFuKGFyuHj5xlWoE
	/e4/nA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22hdu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so7958965ad.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806853; x=1797411653; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=;
        b=jSgW+t3tCBNDR/jo25+zX/d5Agp0jfZmJyALAihbzLPH+dGVhFoC38T1ZBkQNiIWn2
         2kdRamSDlbIRZ3IEHu7Js1Fu9sFdndoEnjrmOAwxqivw2C2f0ee0X6lYPUSsz/IXyXc1
         S8rGqwgSlkvX6c+HDxaB1aztvkkX71/1up4bG6p3kRwKh5OnndZpPFFjTxG0RnCFMDrI
         njxix5d1kbNrnneTyf5xVdM+V6DcGPDTuAQBXZ6DCl3qp/2wha99SWm8DbYxp1Zqv87i
         ayWyYzgF7JW2+agZN3EZFZX2wGBmbJQcKVHiyPAhKmxIzKd4b6rx4sHudYNO8p4qm9ht
         Ybaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806853; x=1797411653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYv8IAKvzBbl6qUQVcHEAEBNiycz/ZWaivyY9C67Irw=;
        b=CNVOixZ5dpEuoR4DovJucplv5reL3jthu/zjD91IlEvfJTI2+9lYRhnD/FwWt1NtYR
         uKGIcuFynRfroCYGV6PV/oCtLek9P3Ux8S5jH7Tdiw1pRFOHxlFYjbyod3Eaiz8kvbWy
         t8fR9S/jNYWT5rlZac63R1YCu0nAGAWwnMDU7GOfOxtHzNnQA8fw8ZQvxXa6k/eVLSmg
         RE15mbTmxXuvTA/3HYn+sntQCAfXD7ctbok1FXk3SC11iT03rgBp7NVY0KXn4enZhEu1
         VbxLrNllAfVrGASrsmnnFYlGIga18M+lnHm/7QaXraTbR0UEr+gRrhkwb1bYWFBGMoTS
         F0Zw==
X-Forwarded-Encrypted: i=1; AL+hErFcYXZVYWCifR3+oTXye2SwSJN+BL3jM+Bda4EqGMH/FyW27XxX06+mah+lHl7mR0Gi+lZjxMt4HPU=@lists.infradead.org
X-Gm-Message-State: AB4q+uES4pgCB3OF4YGYy9ZWFFhKC/cHfQWx5L6Oo3fNbNMhUEVje4hx
	XIqZu3g9HFpZqixwOzImdiE1nHs7HsGjqrSP7JiSN63hkNvhXV0pyp8hn6MqkwUynVxG3+tPU5e
	DXIW2RWF53IXzDQAhPrsdGOgP10GdKuAqKSmSEyvtLNo/wWHe4CaxkY99tCsFX/S8RQ0g
X-Gm-Gg: AZFdTZediJtUIZvajNHsxR/jcJU1rDk6VydBrn+84OQAdoe85RyZcFMLor6J16tqr0z
	FIFcTKxO4rcVwvgNv61vq7ZSme14lelLpjNEhTqaNCsQ2WiUuEFFuRHR109n0+CeklsICY6ztVM
	CEQdPGk6YJnie9HWqfCqL0OL4U62wG/XzVmIE1bUxekwhJ0V1Knh1ejO+O/+MP3J6a51gdRSpvP
	be4cxBHEoRrV+JQ3Si+kdSJulsLPQC5h1JPK8wZ6yB6cYD8pTGMAWMvaZjXck32YZ8/dtt6R1ic
	vbMWERarEqn5VKSPSAuXY9NFVhTFv35t8SUO5NoEe4GesRQ4Dy2CJAWRWK8DGI+woWhndNRdmVe
	CknvBlUqj08GIsBRdlx4XwcecjKneOmJEwzJhrwfYIyqyNiUweJd3wYDrt8APr4wdP84tDhjwdc
	3m
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr19486625ad.28.1796806853333;
        Wed, 09 Dec 2026 01:00:53 -0800 (PST)
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr19486315ad.28.1796806852902;
        Wed, 09 Dec 2026 01:00:52 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:52 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:33 +0530
Subject: [PATCH v7 10/11] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-10-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=6029;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=UU+AodKlfv1Fh/TeHzpw/JIJlEHHUK7vi0KA93L9nuI=;
 b=uPl4Pk4rbeQ8aKO2CV5zVxm804SUTF+r6JE4tFToZpmJ+X72g+vq9FIOw49FzNDNpIXo8dGzY
 cwf8vgFDvRWDEXpUOTKjPjOKFDT2wHLqBEujBSuI43T0CZ+NW/nbW0e
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: JQw2JqbMesIa3jNVsbnsCd8N0nFSV3Z0
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1918c6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: JQw2JqbMesIa3jNVsbnsCd8N0nFSV3Z0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXwd1+XFL460hQ
 5UDPkm6fx6W1/jSfo9kBqWd3tNusYK5orD1vhDusKXIUVcKJWyrInD3wWSTjiZLCsNvXaN43ZKC
 AqK7WP40Wtd2T73KWCS3TBTT7QA3mPDTOFfSN86cR9bYo4XdYPVlW75Ajfv/vZgQIkLwZRW+MnS
 DcFUeiPqgj8MT6eSN6bmwtfzoYriDIpR6reKJ0lXbtFjpKRzi4YpY5rN+UVfFaW3geffQzAySKo
 FILkxpQjjSKqiUHI6IlBi2HrMTuMpscARIygWl7/JHUL1RuKm/wZiUdsBws3TnPfS3rJKgYCinO
 uXZ0DrReZ2bHZs6zmSbsrVYUvKg0EHoAROJ3qNpS0mqwOej8PPNWqUqtokpUlLihJI5n4K/YNkz
 qON2kWlY7SSvdw2RvU/sTD7L1E6GGM8sXu6ur5I6wvGlsjMBptsjZT5rBGbAn5amKRrM98+56mc
 SktWBrtUtgu7n0lp1xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX0h8SW7UNQTAu
 g5EkRAgDZz84B0efrNKjV80rXOtKXjZAi6ScsVnVHEctlL0IIS9yGNDmQCmxaP0SQblzVjpB8Lg
 ZvfRVkkqJE0zSC1EcwJpWnsRsCgoQMs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090056_594684_8867AA63 
X-CRM114-Status: GOOD (  17.78  )
X-Spam-Score: -0.9 (/)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power down the data lanes
- Correct BIAS_EN_CLKBUFLR_EN value from 0x1c to 0x17

Update qmp_v4_configure_dp_tx():
- Correct default TX_EMP_POST1_LVL value from 0x20 to 0x2b

Update qmp_v8_configure_dp_phy():
- Correct 2-lane and 4-lane driver enable values to 0x30 (was 0x10/0x34)
- Add CLKBUF_ENABLE 0x8f and 0x87 programming for TX and TX2 lanes
  before driver enable writes
- Add TSYNC_OVRD sequence (0x03 -> 0x23 -> 0x22 -> 0x3e) and
  LALB_RESET_TSYNC_EN_CTRL (0x0a) programming for proper TSYNC handling
- Fix QPHY_DP_PHY_STATUS poll to check BIT(0) instead of BIT(1)
- Remove post-lock TX_DRV_LVL/TX_EMP writes; add one COM_CMN_STATUS
  poll on BIT(0) to properly verify PLL lock completion

without this fixes following can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

[   34.109482] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link training #2 on phy 1 failed. ret=-110
[   34.111460] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link training of LTTPR(s) failed. ret=-110
[   34.118118] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-104)
[   34.118156] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000 when not busy

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 54 ++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 2f2d9c1d8550..c3ea5f55e944 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3909,12 +3909,15 @@ static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
-	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_PSR_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
-	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
-	       qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
+	writel(0x3f, qmp->dp_serdes + QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1);
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+			DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+			DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+			qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
 	/* Turn on BIAS current for PHY/PLL */
-	writel(0x1c, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
+	writel(0x17, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
 
 	writel(0x00, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG0);
 	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
@@ -3941,8 +3944,8 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	writel(0x27, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 	writel(0x27, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x20, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x20, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
 
 	qmp_combo_configure_dp_swing(qmp);
 }
@@ -4131,39 +4134,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	} else if (dp_opts->lanes == 2) {
 		bias0_en = reverse ? 0x3f : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3f;
-		drvr0_en = 0x10;
-		drvr1_en = 0x10;
+		drvr0_en = reverse ? 0x30 : 0x10;
+		drvr1_en = reverse ? 0x10 : 0x30;
 	} else {
 		bias0_en = 0x3f;
 		bias1_en = 0x3f;
-		drvr0_en = 0x34;
-		drvr1_en = 0x34;
+		drvr0_en = 0x30;
+		drvr1_en = 0x30;
 	}
 
+	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
 	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 
+	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
+	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+
+	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
 	writel(0x08, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(100);
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(500);
 
-	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
+	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
 			status,
-			((status & BIT(1)) > 0),
+			((status & BIT(0)) > 0),
 			500,
-			10000))
-		return -ETIMEDOUT;
+			10000);
+	if (ret)
+		return ret;
 
-	writel(0x00, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(0x00, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
 
-	return 0;
+	return ret;
 }
 
 static int qmp_combo_dp_configure(struct phy *phy, union phy_configure_opts *opts)

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
