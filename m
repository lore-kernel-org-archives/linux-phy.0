Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30281606A681
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bhp0qIeH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWOA/8bi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ofce7wIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8GXyzel534GuaKKXWOWATomqT4+D5wicraKrI6TejbI=; b=bhp0qIeHZVyaxzydH1rYpy8/K5
	yexmC4al/YXkwQKuBneGpWNGJEz+aD1M5VMcjhqUf7hmXi3bC+MSWzlJpy5/P4hJnQ+bkW6hEa8TG
	Ae45zv251miv9NZ+WYgHOu5XWxj637/j4v2xyHRDRCkT7n5yFZGr9w9bD+y17sYnbs++yCnd81nj1
	pDgxch33sRSnJ5DzpyMCB1g/JfoAU6+soj7Ox30XAprHRdMsqm2VGCKUxUV5o5utLwVBFRCT9iLgV
	M31WMdwg7UgLAOZjjmwrXhQtPA4ZAm9Lk3WDa/uu+7ff/KHk232JNuvBZvVcxPD8asUA5BoVni1pU
	5WyFq0Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXiB-00000002XKn-3b5b;
	Fri, 18 Dec 2026 13:09:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXhw-00000002XBZ-47BW
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:25 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsMp2436754
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=VWOA/8biRCLF2Y3p
	j3+k9A+S5OmST6BJOUVPA+Y+BoCrNEixePsp0iAwRWKdi7un+XsGc4Qx4WIliaV8
	OOFuJhTu04j/jOWuBYsKb0WXqCSi0U/urs1V72jKALAZs1KlaUI4Jz+uzuwO/8m5
	Nvsz6rhM794QEOq+0QIT4Q/k0OKJ3YaW7vGoRWY/LwMgzJd0ZiS4p2cGPsR8vtQC
	zw2G0b1l9LUCPq1DHmydQEZ4XNQH9klu5zs3VwmytKh5tOdgjYbDimJ43XrlDUt9
	CBQt4LA5nrLEtAH4dtFB3LW1pww+VFOcxpVLYW39J6c4Fji3A4uOQRpyV1qWnjaZ
	MEtbuw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:12 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1379508b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599352; x=1798204152; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=Ofce7wIh2adHWzsVhfUJfFRoPfOf1UCn1ZDH1Ce0m7w4eoDs1tsnCQ0BqUOv6vRqPj
         cYzdeRo0H1YZCW9H49tE4/4XJvARbmOqdb+1AIki6gQO1IU8H3ZULnPYnFK5HodunVKI
         +9mHJ6y4AM4e/xMa8A4nqRqvpI58PK0go1REtuDRovE0x0OJcDzCGWLd/iR5KUOpwo+8
         o+EFmn5csFdAQ/UXf5W6Fa1jO7nW0fEvr/doH8z3LbXHxBEi5nrAoTGgtsUfTFiLQUoj
         2nZGuiMwg84VMJw9nbcH/13LRDmzOdt/fgEIse8N8URJtwAMES03KWIuAcpoDAoxM1ye
         a7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599352; x=1798204152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=xmbuvzKhYpQ67iXrKQA3v6WGJDttZF9jRMU8A2QGpQT2I9K4pdS2ezirblAiy+pzzB
         KbiXptI624kew5ibsQHWO3Knu1c2ZCG5Mt3VKGor807Vun9xSmKAAjvE9TxMc1aUFUym
         /oH8jUa+te7iS5xDBIF6QQPzMa4JSPZeL58LhmtwYn9EHYPi4rV9yHmLikcmLsP3d0FE
         WfGsC23VLEogrNgaMLeizjKhSG0h6KOxMfVabiLDti81KHrNsbBqABnUB/EY9WsCW8CZ
         ELrH0CMGgne8cSU7Lb7V7kZIxzgQ+w/f7dKCXvq17z3VOFd+nddTa83Che2XVAOB+99N
         xhUw==
X-Forwarded-Encrypted: i=1; AL+hErG1Y1Mfl1PvCFQ/xtfVhKrzboyx/2ssvRW0dKfDZPlcJhgrPpErb0TPDBfAXCm1Pg5kumn1RUwYWeg=@lists.infradead.org
X-Gm-Message-State: AB4q+uE8WHIB58q+nUWOqsocbACh7rnBVcqWhh+Zp5O13QKBqbE+0zKW
	0Br6BF4wiEi6TcvJrepHjvtDVtsvAHT0QWv4P5s/eC0w9lSaH/97qFdE/k2vqMeNggrH/PeKfV1
	eCAlmVUNlSrtBpG24fvlcjpyQVvDG7nZodK5wT0gmLxrZF9UcRZTacchFhiPf9G0BH3TE
X-Gm-Gg: AZFdTZfnM/Rrn5LlyIV7ANNIj8DEqfEjB7Kx1z1vbXc2RPkW/+guOt3HJKdaQRy/xlH
	9RL7DexjIJoeiASLzGNXIEZ85/LjIkH074pK0SmKoVE2jDi05/tenuSsKCjdKbOp5C9270sYWA+
	w+639XLf0IaArEfF6mvONGjouMWQ6zOnVUmPvciXjYeZjtjS0MWEJKc2YXmVbPxvQtTZRolf7UQ
	hTGxQb2H04hisjkbd+quu8rUj3472bKcdi9AEslD+YcYjjcfv3L6Y+OcMGRQBF/Fk5YERVjjOMq
	s79Bh86KIvLPze4GvnECmxsKz+Sm/h8f8zkgGRvg4eNhpOys3R+2bov8lWPLIliLWBCIYziF2gm
	ANsciat7+XemSFcRPH1+2wVq2wQwB1EuCSiCHi55V3qcJZWwwXHcaWUWfPK/6ADsAQxNqqjVoyI
	HB90FGBEQFK4Q=
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462254b3a.18.1797599351505;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f20ff3da8dmr4462206b3a.18.1797599351001;
        Fri, 18 Dec 2026 05:09:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:34 +0530
Subject: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=ZC5xuc2ElsKhKXm41ptB/+JUbS71ki4ZN4lrAVwq7mvOGWBL8REqb7u5vcdPGot72Mec0A9VX
 OmbKwG3QaWRANdunFvW7WF9w3//U8StrBMYcjKUyA+RaitQwEEkdhhk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253078 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX41eqLPJKxiGm
 yncYuVmXTL4M7fO8arDxFhpOf851LkQnaO8P/JROrgVr5FBDety5Cof9ZqYQZWv73u2X0HH2SIR
 ftKVzxiYvgtXWWU9l3djkjwh3yUqt7gImNiN01250Dc8BYUp0ptpgdNciSPGdVg/FqyCtdfLpUZ
 KuDd64vAwD422T48DfJF8PoWvMDzWRG7kHtH+q4fuJgnANHp74I4nknaUeCHLJ1Hz0DBXReRBPC
 2ZA1EiM6/o6WebCxbYZM8yyUSRH/Uvnz1sidcBD80R6Sa726dsBjKLKaaDXyBNnzqHMAK2tmvFB
 dzE3RLf3/FACx7RVCyhWAyF8qxsCeB3KUp6ASJZ6bPCc4GVfzwm2/YJqveDBvsL1L03ztWDtQLR
 rmnaINW/IkL8sMOTRCvPMOysyjoXYfSXVMgZJ36eKjYlL1MF6f0CLdZ4wqneJZcTmPwtqGQHUgy
 BuzLSMRDK+KR+WVdcnA==
X-Proofpoint-ORIG-GUID: eMSkrQjERTItDH8eui70yQuv92st-6u0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXyR5XH7f3/J5d
 CULkPaFMn3XzDzMdXHhSW/v1l97Pnx1l0JoIUWes6f80x1CK3jqkjUC0QXY8ZMkuxxzTCbOO+Dz
 ijmv8uT4MDZylJUJHc/zvJyoamAM0r8=
X-Proofpoint-GUID: eMSkrQjERTItDH8eui70yQuv92st-6u0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050913_084937_59DBEF40 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
