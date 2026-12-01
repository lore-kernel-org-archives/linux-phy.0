Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3257D606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 21:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVt/KrHr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=FRERtx9s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMX+BviI;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJRL3MDV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NBA0wBi7G/nITMHakXPQCmJL2SUlzd/r4BTBWPO3ETU=; b=BVt/KrHrx+hsgLymyD+lv8wxxZ
	kEzFqhNMmxQeC7QTucYH0L1LJD0bwIfNfn5O8NzUCRbJ845SrbLbyMpVTFsEPtsoOsLLwwjkLOCZq
	SNdfyRew97Xd75ZI0y/Ig3Be9dQA9oJELKS4aXaLtoONmunW4j4FrVrspdywA9zzwZ0zuK1IY/XJw
	MtqNvuIZOp3HnaZzA42OigEeBsMuraYMcs7A+6VL7fRNKe3chmm52HHys10zInW7A1UC22LU7E4TN
	e85BYsJPMgpuMOFU6WCglJBcXgxKnxDYcqg8LuUKzttZQ7+Mz618nvOZ2vkyfW3juX6HPa42va5JG
	nFj3q9yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzj-00000009S7F-3uqR;
	Tue, 01 Dec 2026 21:02:35 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzi-00000009S6j-2DA0
	for linux-phy@bombadil.infradead.org;
	Tue, 01 Dec 2026 21:02:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=; b=FRERtx9sBS8s3hO6U2o+d6/EIU
	cDwe+vw/Uy5gGrpGQrIzzBrHpcO0M2f4/lAwvNKMupxIY1rvp01AAK11z/eSVElBSKsFQioVDIxla
	FiQXOakXhx4kulwxHvw0yVlIvZ14GG1h+xRTr5s+GrzopWLSLoEbsvz0MN6yr5bdHcxO+qsujfR/s
	VnJ4xOr+oWuHfvpgr9wjXuFYviPDPatCGu+r1Fl+NhSEqmDvxRrWA/Mnyf9djiS4zd94OzYOWbH73
	xah5DVFBc3QLsklVMGw821G/iU+oTc2XYQWKQ+HUaywSlHdcKi6qsKkbgWSXc0vIyFmlYCSypwoZT
	sP6vxABw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzf-0000000FzAI-0Dba
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 21:02:33 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jg2YA2353544
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 21:02:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KvNSeR0MI1J
	vHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=; b=hMX+BviIuSiX+HcpH0u7tlQYwzt
	42AVOtFs0KGAPeCGCOLppJgOjYpB8QO0yK2T4gygTzwPvuE/I8jgjUx5AWMNZXdX
	Gl/wBYKA3aW0rGZ5GDYVtzlvxiIdBjq1PIfxpFTCtLaYdaIEVUzvaj0u/eWOqjIq
	6RS3YDCLgsm2Ajp7TJMLLqFhPw74r5lR+n2AVUI97NNMIVqKjhMNxwv6zln1hReY
	2iL6isdhGuvFiH+pJjh0+w8PTQ5GEBLJVX/z9SpNVE0MTpYOZO97L0uw68f+n/uj
	e73KDCntmFYdKDRcipb+coWTTCfOyvScegWFJTqot9Ct2Q9eWEHfdZgaB2A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9g81h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 21:02:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so78645eec.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158933; x=1796763733; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=;
        b=UJRL3MDVs2SaC8ED1qQKGnd5DMnYuIeZSNJvrB2jiwFxygBCL+w1Ud/wEsiCO1RRa8
         Qn3iFACcn4cT/SI3mCvZdHxBXYwML5VPlxZW86yfdyZ3e9tr31JrvzBCkBuWT+Y0kZwx
         F1P/7r8vP2OrXybpA0nbtAOx2GZx1aP0r4Yn3argo9nEsjJGrlTSKjhLAn54KjsgPGwj
         GLy6rRl9AkS8wess3gjLX2rcOVXmzsNJ4nHZtzvJYkc06QW/RhhOEdPHdVfh6Gt39K6B
         BvA4NlsVegaem15pZdTgWeX4VkvT8V6XVnZEUyk4DH86Hn1PIwILBi8xlL7ChqJvUb7A
         Re+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158933; x=1796763733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNSeR0MI1JvHEwa92yJqx+m8bb64SBvPO5PQ3wVXdM=;
        b=ZFcyy6D+JCio4dm9bDo6FqgruSnmTUIK03aVpXXHN+VhADG8BEYVNDK8PXZum9/54u
         zRAUlISO43kWDAHVP4gbb1mpqFBZwr0rfJ6LWKI2ZTWFVSLg3RLNEiC4LCfNOe7aXOed
         kKLcXF8riKUOV/LTroOEBm5RD8IsyYjKtcCesY+eSU4HkHOlHgo4/AUdN7JFZ43dEhHa
         MOwdVXnejHKhQSPOPFO2KHSzyHAV/bU2D2hTIIzHZORqR+6XybdbwLLSB3m8JdR5OFbV
         BX0SKeOvz88dmubuLGrNId4b+LIHaBD0pKzQzoyg39jqC6jKTVtbiN4tAEkf0224E7WV
         xyYw==
X-Forwarded-Encrypted: i=1; AL+hErEyy1zCiaJyjrWBHmnjkp1BZ1qOxJRNzXmJIQqN17ueoqahAF0uj8cs6M5a1+JIpEs+dWJfllbA8cg=@lists.infradead.org
X-Gm-Message-State: APuU4Z9vO6vqWDnpXMiH55Ho+iH8vFyqMV1yr2wFKiIqTJKA9X2yoG1F
	l2Jqgv5lurzx9WbxdQIcuGr9NIbl7wzEz0OJ/J7uybaUnrAVtWf2aa1srQAW0kEjfGF1BZ9NDxM
	S1OMU4jQnrR4UFg0RytzbtWpCGCSxDb+daOydx5GcI//0u40WM3MnXyTadOUkHCrgeo8w
X-Gm-Gg: AZFdTZe90SxDUkG/6gZ8Pq0K7Av2Bn9D/PptUmKWBAZjJS1IDAjlYvfKCAu51lc+1Za
	5Q1a29siCBrBlQ27suLMPV9vXMbwzUkzv2ZN16J2YsozS/ktcfXMUyU+Dwl6EtCSs/TmN7pyPst
	KDbspj9V4xweyLbAkWSsWdqxEqrt8zCnYIZMK7oJgQNNfvVhSep4ZsUYuWcfVL1FgX3T+KUGF8R
	ZKoPQfi90IdQYKHjTOAB34UQTuoXEku/IZtVM2B7YIYGLKVdyJJxghkhrc5LrLPgixF+hpqLXZG
	oK6RsYEBott7jSwbjmw183P//6ti97Re85x5oWQv/52W0+OLj43SdR3wR0J/IoYqx/tCoced2cc
	Abr2ownF+f+s0Z0fJwHutd50X1parCqTBz5hb4YM6NHsmWF9HqwR+14PpLRaJBK6Kaq61Iq9N8X
	zlPwcG/QINrXH+5gkQ/SVAwYVp1q6T
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr41263740eec.29.1796158932706;
        Tue, 01 Dec 2026 13:02:12 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr41263702eec.29.1796158931929;
        Tue, 01 Dec 2026 13:02:11 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:11 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
Date: Tue,  1 Dec 2026 13:02:04 -0800
Message-Id: <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: 5DaTMKsq9K-josDqZxVwWC6wBv6xIvCu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX/FYZvoiP+AYe
 FPWMAK11J3il/ZN5gsVPU5ZOPuUJIqL/Xb2b0f+0QtkfpzfKLCP7rc6jePkepSlBSFgMcXrOb81
 Lz1klg3d8Pld3bMszmorVHKh+9cYBbs=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f35d5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=vzFR7srYsbGdVrX1znAA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 5DaTMKsq9K-josDqZxVwWC6wBv6xIvCu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX1KK08NUwLXMD
 LMKa30ua6YR7m6AbQ9N4+qMWBskpovYr+3CiXUFz6m9Qp66Kh2q5yzX2a0UwCwvoAOIStx+XPuP
 2SBsy/kzozgZV50VT72kTDZ2ETfeppfJzn8RtZXwyKEtUeEAGwQvhCAC1GEsB8vjD2SNGlgLKgF
 X6f9ScQoNc09A2NqpORNjFWtGAgtYmZ1MBi9dHJNhyw9p44rjZHkVfIwF6DQycBomPC2RJvsn83
 5HWw/+j06fDwnoSRIfH1x37d7w0bK2AiXxp3K2GahR/xaaAJFX18rLXLOQsnaQmCwdpW8jnQw4M
 BD6zZ/XS4kCb9ZFgE3EtreysE4OCJpLgQKfkQymwOSaGUU4wqv49WCMlh75Li27bD3uIUlx85GG
 hU1/Mjf8OkHztH6o2iLjW55U5NbX6zHf7ZtVSh8WeWTX5KoSIWfxv1c2zYPyt1eT/prpr7dk0H9
 hwbQKr5FqRJJkSs1qbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210231_362560_21231EA6 
X-CRM114-Status: GOOD (  17.34  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
table: a CSIPHY with only a single, unscaled power-domain has no
performance state to vote on, so running its "core" clock through
the OPP framework buys nothing over a plain clk_set_rate(). Add a
no_opp flag to struct mipi_csi2phy_soc_cfg and skip
devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
the OPP/performance-state handling in
phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
clk_round_rate()/clk_set_rate() on the timer clock only.

x1e80100 doesn't set no_opp, so this is a no-op for it. The "core"/
"timer" clock-name strings themselves stay hardcoded literals: every
SoC this driver supports uses the same two names, so there's nothing
to make configurable there.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    | 72 ++++++++++---------
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h     |  3 +
 2 files changed, 42 insertions(+), 33 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 269232499fca..8bebc943a771 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -32,40 +32,43 @@ phy_qcom_mipi_csi2_set_clock_rates(struct mipi_csi2phy_device *csi2phy,
 	unsigned long opp_rate = link_freq / 4;
 	struct dev_pm_opp *opp;
 	long timer_rate;
-	int i, pstate;
+	int i = 0, pstate;
 	int ret;
 
-	opp = dev_pm_opp_find_freq_ceil(dev, &opp_rate);
-	if (IS_ERR(opp)) {
-		dev_err(csi2phy->dev, "Couldn't find ceiling for %lld Hz\n",
-			link_freq);
-		return PTR_ERR(opp);
-	}
+	if (!csi2phy->soc_cfg->no_opp) {
+		opp = dev_pm_opp_find_freq_ceil(dev, &opp_rate);
+		if (IS_ERR(opp)) {
+			dev_err(csi2phy->dev, "Couldn't find ceiling for %lld Hz\n",
+				link_freq);
+			return PTR_ERR(opp);
+		}
 
-	pstate = 0;
-	for (i = 0; csi2phy->pd_list && i < csi2phy->pd_list->num_pds; i++) {
-		unsigned int perf;
+		pstate = 0;
+		for (i = 0; csi2phy->pd_list && i < csi2phy->pd_list->num_pds; i++) {
+			unsigned int perf;
 
-		if (!csi2phy->soc_cfg->genpds[i].scaled)
-			continue;
+			if (!csi2phy->soc_cfg->genpds[i].scaled)
+				continue;
 
-		perf = dev_pm_opp_get_required_pstate(opp, pstate);
-		pstate += 1;
+			perf = dev_pm_opp_get_required_pstate(opp, pstate);
+			pstate += 1;
 
-		ret = dev_pm_genpd_set_performance_state(csi2phy->pd_list->pd_devs[i], perf);
-		if (ret) {
-			dev_err(csi2phy->dev, "Couldn't set perf state %u\n",
-				perf);
-			dev_pm_opp_put(opp);
-			goto unset_pstate;
+			ret = dev_pm_genpd_set_performance_state(csi2phy->pd_list->pd_devs[i],
+								 perf);
+			if (ret) {
+				dev_err(csi2phy->dev, "Couldn't set perf state %u\n",
+					perf);
+				dev_pm_opp_put(opp);
+				goto unset_pstate;
+			}
 		}
-	}
-	dev_pm_opp_put(opp);
+		dev_pm_opp_put(opp);
 
-	ret = dev_pm_opp_set_rate(dev, opp_rate);
-	if (ret) {
-		dev_err(csi2phy->dev, "dev_pm_opp_set_rate() fail\n");
-		goto unset_opp_rate;
+		ret = dev_pm_opp_set_rate(dev, opp_rate);
+		if (ret) {
+			dev_err(csi2phy->dev, "dev_pm_opp_set_rate() fail\n");
+			goto unset_opp_rate;
+		}
 	}
 
 	timer_rate = clk_round_rate(csi2phy->timer_clk, link_freq / 4);
@@ -83,7 +86,8 @@ phy_qcom_mipi_csi2_set_clock_rates(struct mipi_csi2phy_device *csi2phy,
 	return 0;
 
 unset_opp_rate:
-	dev_pm_opp_set_rate(dev, 0);
+	if (!csi2phy->soc_cfg->no_opp)
+		dev_pm_opp_set_rate(dev, 0);
 
 unset_pstate:
 	while (i--) {
@@ -405,13 +409,15 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 	if (!csi2phy->timer_clk)
 		return dev_err_probe(dev, -ENODEV, "no timer clock\n");
 
-	ret = devm_pm_opp_set_clkname(dev, "core");
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to set opp clkname\n");
+	if (!csi2phy->soc_cfg->no_opp) {
+		ret = devm_pm_opp_set_clkname(dev, "core");
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set opp clkname\n");
 
-	ret = devm_pm_opp_of_add_table(dev);
-	if (ret)
-		return dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+		ret = devm_pm_opp_of_add_table(dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
+	}
 
 	num_supplies = csi2phy->soc_cfg->num_supplies;
 	csi2phy->supplies = devm_kzalloc(dev, sizeof(*csi2phy->supplies) * num_supplies,
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
index 7e55ae007370..6cf9e5b956f7 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2.h
@@ -68,6 +68,9 @@ struct mipi_csi2phy_soc_cfg {
 	const char ** const clk_names;
 	const unsigned int num_clk;
 
+	/* No OPP table for this SoC's CSIPHY: skip OPP-based clock/pstate scaling. */
+	const bool no_opp;
+
 	const struct mipi_csi2_genpd *genpds;
 	const unsigned int num_genpds;
 };
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
