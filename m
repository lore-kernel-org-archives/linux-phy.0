Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF524606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFsmueQS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=EZQwrZD1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NRP+xUQZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f4kOTwwSCFeITAEMZCIx+qNNfuQlULbqXsbKU3ai0t0=; b=PFsmueQSw4OuwVdjwvDs2Uyrsq
	7uYK9mDepp1w04jTIqY2jZBN/PwCz0HiWPqpXDmqtuHEaeiALLo5tmn6QOTm2Xb6xa26siB7aIvCI
	GNRgl1BdtcCdd7r9Vpb9XlFoMh1CBjGKzsxyi6ifAfSPZlmEaogohCSO9svYjPKLGksi0bW9xm2g9
	i8fgQrVsrf54w+/KMdX2m6V4dO6ESpmCdlUEokyEVp5RQ9nIEwaUzn0Z5AylatKI7Ip6/NrrAIL2G
	tb6Uq44WYy8uuhbLLBqN1MQ2omuR9PmbiuepJLMk45wDI/ywWXtDbFea0elIGv93ZRaPZUUwNVTy5
	mH6HBCUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8s-0000000AyjB-2uGU;
	Wed, 02 Dec 2026 10:00:50 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8r-0000000Ayh0-0sZK
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:00:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=EZQwrZD1wPjBzCm/DnBioPoyxT
	fI3t44iWPEBK1LGclG3Os+zGAz/u8W7SqZHayyPNVqeqIkjIOGu2MIhElqr8c7le3w8q3f/E+72B1
	W02W+AOLgXK3J4BjpCJzAeGyDOxJKlHkp/N7nnhu8v4DmpSsqQ5BB9KsLrZjfCIalNktXUZhkP365
	c5/8ncfkDjul/0Ua5acPE44ZCLmv5ZnGfg/zb4UuegNoHL7aawII6z1xm+u7KMDVSLRin8haRrnKx
	qiTUF5j9BNPS+w4wdWFILhP0WF5v+WtGn/3gG8jlBvv1l7eFM+azW8VaQlCa/oLvXfs6RyvfQI8PF
	OcAGAiFw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8n-00000006BLU-1x2e
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:47 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9Ox018878
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=mHeHR7js54H38UR6
	VjaraH5WOlIraeiths3MO5EgnUNyc5Pp7g7n35dwRDRBTnBbUC9Zct9u9DBMBm+h
	isi4MIWp182650kAi27ylJUQ+b9Q8lrR76dCdDOnsw6XGL9vsLN+dX3HBdlMwYLf
	GaQNl9pVnvTQmKniYw9brVOJcdeM9RP2agDb5LbTijF+x5V2bqb6DmyGav/8IOt4
	u4pUb/sIQgvpiYrM3wiAC3evoW5Sx3hlWrSSVSeK/2a2BgX5fOeqox0uHac9hTOR
	fOGgBTQ/dtZP/xPIYPkqLbEhnDbLDkQwpUWrzs2fQT2OBX0YQ800tWicvaHO+Kdp
	C8vdUw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0ax0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91b937ecbb4so46758876d6.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205642; x=1796810442; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=NRP+xUQZ0QZICgflHJZy+QxmNEVdTNeV0dmY2oF7f+JPaqfCr0/VT+0NLgfYiY0wYM
         YQo1VxnuFSORGRXVr9XAMgHLtWm9cfGRk9+J1yxmnVbzMqwdCWp5sdXg7HunPEdFEZVD
         GU38SS13XjZbgPOi5BD3IK3Ik36FUwe+U/7NjrPBdGo5DLu5vYAQIB7rCu0MUnKOzKFT
         yER8O6JxEpbYOcMTvnYqe197EwGMMYjg+j7h8y5nzC5uSOLIIUbZ98kI4/cmb3eCGqRb
         pV692s6dUPK5K3oN/z6xwtZfeXdos0QF+Y1ViKovz/GfVsi8Wklkwj2V9doacE+ayB1N
         XFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205642; x=1796810442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=mUhkSB1/H97e4g6NNf+DiVJEC8l0eYLpwgoNXcPU7oTHqCxiKY6bm1au4MjNpMqQ6J
         KX5GWZi5ZwrB71CiK5qjFhcPSYAwriFo40rkEWiQZC62vbUGq0LwEMrkhxHDjpLxk2TH
         oK1M91H449y+b8XPaN4nZYfMDYbiCu7JluswzOBmE4UoSvYxsIR4EDwokVTyXJn7nZCr
         4k9BOv9vBPesm2BVnIeWf/3aXSq45FSFuzqIkdEPS9cgSdv0n2PWEczxbXwAnAVxPij0
         RCBmTMCq/8Xo3KxHfoZrG+Kk3ylYHMDEHw2Ox7zIzvx+Ye/tbvB9iZcixWY053tBvgg/
         8DOQ==
X-Gm-Message-State: APuU4Z+lXog4nAX8IQO7jxnEk5zf4bLWoLy5INa6p2u53wHZzfk92KZU
	j3oaliBLpAanaHHWAA2kyb8GY82Bp5eZGajNplxSyeZy4+dK3IrSwD7CpGuWDsWH6r9AltBJ5BT
	8ve/qVTg7GtupP19/z+ldtRotHpuZ0QO1zSR+Jy3OAGi27vokcWhIYUNT0YwLl06qgSbn
X-Gm-Gg: AZFdTZcYmjDgwX6Iw7aMnsG75lmyvL9XFcWR+wBr7/5lFYBrfhPujR+0APTk/fCtZXm
	289Wz8BUpn771nnRL9Vr/27YeX/faRCFV4/7SQt2ESFq2eC772q0wRdUuiEDQjDM1t6IwQpsuIr
	V/uanghiqRtzWpFGStij//+iOds4AtRe9mWkmA0g1Wcg14V1suBRgcJUufhyTGdI6JBUZrHInyM
	/5mGKGjKfaDPJwIPYpIx8wKP2kKKumO7D7woY0/JaFa631IdfuAJjIIvMF/EdL/SFX3eeq98MgO
	bqSn8VsawNJPEEvdc5qkGE1zSmWupUHpzM8A5FnqED5h6iIQ4R5LTiNWcbKl0lADTKNjLHNzpS/
	BBOzQEVweLHlIBnYJhNH5pxR2bRmFyz5aBKrEyA1JgBYjqRN3dAOlivME8RjhkW0tyOuG1i3fE+
	8801x9QzxyW5dkVuK+y64rbJFJ2cmcnzsmL49CQ1Y6ng==
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743186676d6.0.1796205642354;
        Wed, 02 Dec 2026 02:00:42 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743185876d6.0.1796205641814;
        Wed, 02 Dec 2026 02:00:41 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:37 +0800
Subject: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1142;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9ZRxqhSXodt/kYFnZ7WCBluoxn8Krq0lCrdQ8xANof0=;
 b=fUSanZAYmlaQEKYhhQZpGeA3F6mnDhCXJv0IVMOiTJarZPsWPQCqhk1Mqr5CLAtEFs1TxCnm6
 prKWm/lKNZMCd+xf8n2zzDj0Z899Fyn87reAiIyOdaEhHiiDkRHthL6
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/Xw1WK/i4j6F
 fcJoBoqJMomMQNHO1lVSiqGV8DYsR2fnU4sklTWrsbu3PpI91QLVJfZ76wTxyVb+HO8wTeAseFL
 OSVyPJg6VPZUciLa9mcaBPsCoeTEGraW8eIxnch+vTDF2f6LCUc+km92FjbAQMl3cecIIzH9OAE
 dIsQND3PZs55GjZMCP1yTWufZkkryuF9Xw4a99r7wmY8Cbzs0W6lktpVzJWWo7epC6A8JqLQTga
 qwO/GQyWbb5XVsBFPDB9x8dR7B3GaVvWWGI0wX94X7BnLvLg4gq0hx4V7cGEuR5/95+hZmh93ka
 9dyioHmpNGRLRb2G1m9wyd8EDM+ODHJhQcJTr6BHaMsFFGdozEVVs8jHxEa43frjREWfY8wjb76
 3UrMztC9fRJICbeDLFjml1AxmLVrnE3ET+sgZzywa7NjfeZ9p0ejVFu1BSscxMGMOEj4B0pL7HR
 3zlU6YajjjYjIOgFt4g==
X-Proofpoint-GUID: xt_yJy-bfRC-KKg8e2wYI0PZmPdV93kq
X-Proofpoint-ORIG-GUID: xt_yJy-bfRC-KKg8e2wYI0PZmPdV93kq
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec4b cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=phzA4CzYhpZqrDFsW3YA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1/pjeOhzLQX0
 zhVvr3u9IFz4AoAbX1EJs98WfwV+1LCIk/EibihEIkWOy67CW150kisW1iXvna7T3cz30mOPnot
 vUqRoQ1hSNyn1q1IEoc7wiH/I7Hq35s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100045_936859_2421A326 
X-CRM114-Status: GOOD (  10.63  )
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

Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
to "qcom,msm8996-cci".

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0ec1ef6b34859709d10a2a36fe36f5..f16298d94177f906790c18831bfbcc5557a5accf 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -26,6 +26,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
@@ -136,6 +137,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
