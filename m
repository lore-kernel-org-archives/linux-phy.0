Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD48606A68F
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 21:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mwxhPOO9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqGF9E3y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aetJ5F+I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cXCWpfuyYb1FKvhEKk8z2A5WBur48bPKSjG3Ro6qYzY=; b=mwxhPOO9SXnEBfKLUj1SPDSox+
	e+dzWElOfpQEnxCAc7RBKNAzIXtcMaLaNW8bPPiBn23R1HeL6BEk69RbFbmi9hSIQLwtZHrkj/r3m
	zVogb7GTb6/fxNr/rDoeUuDIZI5IiC3NHAVHrrZfZGunzBb+RJ+h2T2D8S+vuzWRe+f+3tkdxmAph
	Nsn0FYYQgqOEj607r40LcDnooDtWx494esdT2waG4QeG45BR3d+GC9lKtfP8pOnJLYVCAEixNF6kc
	cBBV+tlt+/b9YOtjMOMf/PpRQ9kbPfaFgvRtNX1nxPGETn3KPKjvB+M4rxB83/MHuOwvMeSPYA8kY
	7lLt3jeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzP-00000009S4T-2sCo;
	Tue, 01 Dec 2026 21:02:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzN-00000009S44-0nrK
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 21:02:14 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JckOo2727221
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 21:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV
	4Zm//CY0=; b=GqGF9E3y4YR4q1IlxpjRlfdk+VRZFUnIC9kZMjQ7fWF7r28HELS
	V4zVoeJGPdUAFqiGEXF/vf/ee98gMGFCLg1Y0VhU2fuNJz0eNo8MOO2/ny0MJXK8
	vqfbqDsygR3FNmvS1qIOGO97dN40VgspngIM1nXt2i9aO6pPIa4Dz6sis06S6J79
	QC0pszXkQevhRMsbHtRF4QYNkc3vCb0BjYTCMl2uztUZMd1MSjXH/uKzCRVNTF6A
	MpK6qsDupBCoPhiCNPotFAZBKkAZeSFFMp9EfCrqcQlm3dGruC97g2Cy/rYsipAZ
	21q92KRtXZL5ntBGmEGfRUGuiU08NSeN7PA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k088dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 21:02:11 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so11323154eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158930; x=1796763730; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV4Zm//CY0=;
        b=aetJ5F+IUCidk1KvQtWGoNV4tgSxHHX9yUd9hT38Dovl8JfluycrfRrlVVMysVKAPV
         qZZ53wKCV/AOUyMUgNBeKKBHBX508asDm5TtqnGyvBGeJDr+Pgior7JUSwk1iQnCTz3d
         hQAQpoO4OxMTuBtNhkMCR5YIUyj7wa3SDlshbkQVjnK6859e2/svbx+xQleycQ92HvIi
         AHs1gihTATo6yBtw2+20kpgltk985qLvoc8ag930i0BmCl8zxDL1Ds73tXw7rW+PI7UC
         nkZtLp+kMJe3ETtLiY5cPnRliWrV2HwvEUaxZmMT4PxQ4rBcKYTg7pbZTLJSSV18atn/
         zmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158930; x=1796763730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV4Zm//CY0=;
        b=FU8egB+rJIMS5yf+XLM1SrbnVq2njoSp5q3Mxm6vW0qBTNiQICQILnX/ZQ4fludVYb
         fTwM6JayYo4wit2oCzvaUc8aYL0KdPOD8Xm3SQzGGNtNtEq71Aqc6Dg+0lx6PyfVb2L5
         w+AmomZDHuIk8wsI6/FlmibfXyVvqvDvjM8IiAMYHXfLwzc5UiVkxGw4LTwW25PP26D6
         kUpdTXBalinNY8WVZGD+vywf5XUwJHTHgsXfGOM37sgPzA0/CoRNnYR0xSZcErxqQC/b
         z7BtTDqrVSLrSNaIAtmKoN/8264sDkpR3mfXmJcXfeJsjT7XSApK29DKjwmUGiS7Hisf
         oScw==
X-Forwarded-Encrypted: i=1; AL+hErEzWFJkyZ8q/F0lGJItk+Dl6We701Aad4XpquMNNWqVWgcKnYxrOA1kKDG1s09vyM9SFrqM1MrmwCs=@lists.infradead.org
X-Gm-Message-State: APuU4Z8gLL7cAMpNgl8VYITgeECqKWTA4Isga8sxSK8d81Z81ELE0PQN
	caxAY7AEIIIHX4oAzkCOZsQW697dCFc90F64N7bmJDmGBlsbHnIxOx7k5I8ED8QvPCG/Rpwe3Gu
	Ni9xzU0tIrhIyirorKdPHqngoClRMYHuPoWJkFPNM2aZ3NAx0S1ckf4ITCBEVlfk0p9bs
X-Gm-Gg: AZFdTZf8PvOWweMP/3cIxYan5LNIscMuJ7zqjU38kZooW5jbGDAbH9LF0MFLjxMOA72
	B+rVxzzIRQau0tNJ3nY7CMAT6Kf71vOzQah+RXgKQ7I1pa7xmX4tahTtoMddNRPLPzOx7JmwW+I
	7q/+DAHNTwuxHsaJpVrDlKMb2mLiJ8dwB5DbUlcflXpIT7F6EjvXLkvKU1S5r60bqTFKJwrwLoC
	7WHvETO3hwOtsJvMDOqahu40ng1l1FZdCDsi0gXJu2/EOzSFLJL1XUBh0gSJZtvsFKeVoRpMcpn
	CRcJ/iumrJ5R1NL+bqh55CIL56bqJNqnbbuZjRSU9Wadu+3Q+Lv+CFv91M7jVVYgcqX43FQsTtP
	HPDeC6ViSAE+i+d4kVwtfDSgA10ZLZw2BHg+jNe2JZWm7WGMaDOLr2dNeBuAfezE8msYisEMg9P
	3+UBQ+4hAZK6xAGMpWQB5BGSZu2NBk
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40752911eec.38.1796158930145;
        Tue, 01 Dec 2026 13:02:10 -0800 (PST)
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40752872eec.38.1796158929252;
        Tue, 01 Dec 2026 13:02:09 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:08 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 0/5] phy: qcom-mipi-csi2: Add D-PHY support for sa8775p, qcs8300 and sc7280
Date: Tue,  1 Dec 2026 13:02:02 -0800
Message-Id: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX+BnL6hEKeoUT
 IrlsOHc0FQ3tXH6bcxpodcfISCJazyiatu4Q3EJG4JF9KYOE4PUG20Dpml2BTg1gZpVIRe9k5pj
 /ALC8b3ZTDKwNczMuK+OPBcBnbm97Q88kKLi6fT5dl5iyUJbubduT779LNobjoJujHGwj11TWmY
 DkWaLH38f8FBBEAGhtePunTmDkap+2c68BG1PM06+dOwETdPCE41T0FZVU4lFKFNeVmAMhwErGB
 6eI4ou219Uyi1my3a+sgtZkw8sHJb4K67I7dRjFdnuRLHPZXPz1uAe9OzjgKeqjb2lFa8NLeRjt
 wOD1eT3Snca1Wke4Iwojhu75ahtER3t4gAUqT3OHH+kZiLNNGolXjPjRh6FfhYxpqFVYGZLOrri
 Gc0orb0lZgJlzVh7Me8ar0TceCtdGnD3UefhD64SC12UuNlM2LSepn9lqjU+S7EBuJmppVOctN3
 ATf+9Z4/yvfHHdjFihg==
X-Proofpoint-GUID: LudZ1uExiEBPiPsdiWvt_1h5XJ7QCW2K
X-Proofpoint-ORIG-GUID: LudZ1uExiEBPiPsdiWvt_1h5XJ7QCW2K
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f35d3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1CCf0RsV3WIdBB_ArQoA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX2TTpSeYg2jsK
 07PZoSq8Fds/gr5D+VtGyMuxU7gmIPxXZJlPjGPlHmumPD7Njs9F/U4rFRuNYAYV9dgCC53XXmm
 S68d5czWx1jmJrlVqgXm5MgP66arwMQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_130213_374011_60785FEF 
X-CRM114-Status: GOOD (  17.40  )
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

This series extends the generic Qualcomm MIPI CSI2 PHY driver
(drivers/phy/qualcomm/phy-qcom-mipi-csi2-*) with three additional
CSIPHY variants: SA8775P, QCS8300 and SC7280. The driver currently
only supports x1e80100; these SoCs let CAMSS consume the CSIPHY through
the common PHY framework instead of the CSIPHY logic embedded in the
legacy in-tree CAMSS driver.

QCS8300 shares the same CSIPHY D-PHY hardware as SA8775P, so it does
not need its own of_device_id entry: the qcom,csi2-phy.yaml binding
declares "qcom,sa8775p-csi2-phy" as QCS8300's fallback compatible, and
QCS8300 CSIPHY nodes bind through patch 4's existing
"qcom,sa8775p-csi2-phy" match entry.

Patch 3 restructures phy-qcom-mipi-csi2-3ph-dphy.c before sa8775p and
sc7280 land in patches 4-5. Up to now that one file held both the only
D-PHY register-programming code the driver has, and every SoC's
register data (x1e80100's lane_regs[]/soc_cfg so far), fine for a
single SoC, but adding two more would mean two more multi-hundred-line
register tables piling into the same file as the programming logic,
with no line between "code a reviewer needs to read" and "data a
reviewer just needs to skim for correct addresses/values". Patch 3
splits that: the programming functions move into
phy-qcom-mipi-csi2-core.c, next to the rest of the PHY-framework glue,
so there's a single file for all D-PHY logic, the register tables move
into a new, pure-data phy-qcom-mipi-csi2-dphy-regs.h, #included at the
top of core.c. Patches 4 and 5 then add sa8775p's and sc7280's tables
straight into that data header instead of the old mixed file. No
functional change in patch 3 itself, register addresses, values, and
param_type tags are unchanged, only relocated.
The restructured files looks something like this -

                 camss.c
                     |
                     v
                phy-core.c
                     |
                     v
          phy-qcom-mipi-csi2-core.c
                     ^
                     | (#include)
      +--------------+--------------+
      |              |              |
    D-PHY.h         C-PHY.h     Future Modes
      |              |              |
      +--------------+--------------+
       Mode-specific register headers
       phy-qcom-mipi-csi2-dphy-regs.h
       phy-qcom-mipi-csi2-cphy-regs.h

Tested on sa8775p, qcs8300 and sc7280.

Changes in v4:
- Added patch 3, "restructure D-PHY into core.c and dphy-regs.h" (see
  above for why).
- Dropped the "Reviewed-by: Jigarkumar Zala" tags from patches 1 and
  5: that review happened internally, not on this list, and Krzysztof
  pointed out in v3 that a Reviewed-by with no public lore link isn't
  verifiable.
- Patch 2 are otherwise unchanged from v3.
- Patches 4 and 5 are now in the header file.

Link to v3: https://lore.kernel.org/all/20261105235137.2635442-1-anusha.nandi@oss.qualcomm.com/

Depends-on: https://lore.kernel.org/all/20261102213936.1251316-1-anusha.nandi@oss.qualcomm.com/

Anusha Arun Nandi (5):
  dt-bindings: phy: qcom: Add common qcom,csi2-phy
  phy: qcom-mipi-csi2: Make OPP table optional
  phy: qcom-mipi-csi2: restructure D-PHY into core.c and dphy-regs.h
  phy: qcom-mipi-csi2: Add sa8775p D-PHY support
  phy: qcom-mipi-csi2: Add sc7280 D-PHY provider
  
Jigarkumar Zala (5):
  dt-bindings: phy: qcom: Add common qcom,csi2-phy
  phy: qcom-mipi-csi2: Make OPP table optional
  phy: qcom-mipi-csi2: restructure D-PHY into core.c and dphy-regs.h
  phy: qcom-mipi-csi2: Add sa8775p D-PHY support
  phy: qcom-mipi-csi2: Add sc7280 D-PHY provider

 .../bindings/phy/qcom,csi2-phy.yaml           | 201 +++++++++
 drivers/phy/qualcomm/Makefile                 |   3 +-
 .../qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c    | 385 -----------------
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    | 306 ++++++++++++--
 .../qualcomm/phy-qcom-mipi-csi2-dphy-regs.h   | 388 ++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h     |  24 +-
 6 files changed, 875 insertions(+), 432 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
 delete mode 100644 drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
 create mode 100644 drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h

Best regards,
-- 
Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
