Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F1D606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 14:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRRYsbB5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A18BCt1S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMopNkk4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kLHyPfVVpmVm7YWrTiCp+vQoMo/5939vZY5/YV41aak=; b=zRRYsbB5wtC1niSj7ilU5ovLvB
	HbYozJatoZaJuMl6JOqy7HUISr1ecNO+hPlQtPCbOntSSoAbt5+HHfttw05tS2tElYlW4nDuFNQNA
	urfcyk57Q1YKhRZJL3W7mNJjVVEFZaFJ+W3ezfFo3XoasIFn45QapRboakRDRUse/zmNM7g+1vlmG
	wtL+R9I9pKc/jAymXgu+ubL88/Y3z6myrv4tTjiwdbTZRxbUNuA/7OCTRMI6Ym1SUjyEP079CBR/X
	GoM7mnrjWsU+n4ZzLBcP5iRA6gSIlg68htKcf6NuMEqR2U85qgm/bwYL7dnr5n+JnFCY05j+RuLsY
	12imuouw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYYO-00000002i4S-28p3;
	Fri, 18 Dec 2026 14:03:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYYM-00000002i3s-0E6s
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 14:03:23 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdrB471304
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 14:03:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EYFBaMEA04RLL9sTgaKhulsr
	QVd4DpbxaogQd6dR1cY=; b=A18BCt1Sob4w8kGfM7rbsy4/yPuKZlPMg0EFOZK+
	ewI6Zs7PDd/r/gVUxxlQeOm0MVbYioOW+V1vNaE1fcBHZ/xsheIc/CLH6OoPElIj
	5vR6qcRo3FGMNIRekGTCaE9YtHX97q6rsTgY9k6yjCdb+TY0xZJK4yctEKU0zNRJ
	GHnEMKnsBsJUWQYYJxkCWLE2jgNVow9m8FgbfhF5r3aiYIHKS7Yf3pVwbjf3fo92
	zniGj542K7B+enl3HWR6EDsi9jMGYywjoH3KA43QGPABzE/SBcEORmC4H44IvYi1
	TzpVN3/K7vXUFzA3VfhkLKfSv5ARtzCR5/Ze5ytrEu9UuA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa9fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 14:03:21 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd85c85ee8so210368137.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602600; x=1798207400; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=GMopNkk4F3VOLxKEvZHU0IAJValtX0TWQGfAepMXFMeUbtXnj9f6cnnPwTuM3nurcv
         bjWbFSfJRg7zqhxge1o3bCLJocAudr3MiBvQEkWA1sOJlh5p7KYA6W+aggLtHKGCRRKO
         2ewzE1u4SQKQWkYt570lM+qdhJ89548nkCdeJQPJxQILhTV/C6J2cC6xguvMhlnBi92b
         HeD8unzfALu0DB5V0ozoErdZZKDIdlbBsNtKmXvA1whMbkCQHFkdrlRCY8NA2d6w1Bvj
         gRJewFpXwX8KsBzAbtPfzKSXgfC48oEbJ9vUFZ/oFvZzHhCHHS2oHVm34rg2rFeOobQj
         6ryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602600; x=1798207400;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYFBaMEA04RLL9sTgaKhulsrQVd4DpbxaogQd6dR1cY=;
        b=cyJjA1PxjnQbGUjli4OHtjQp71/+aPjMVMBR/Eq/2omAAtKpOU6fDNby7UVDmFIzwR
         gN1svl2TVD1u7i33SRFm33vpfLXg3E35Q4qur4N8hNRXyG+7NsHayV+BKZwHp7Bt/XDJ
         2bwYmZhe7HA6CwDX+S2mvUid5clKTBdz1c/t6Z8H6SVmmG0Ig+CuTbOtFj3JXg0RrY0Q
         popHs6Rbwy1nxU+YmxynSJLvZrChwS/HZdQq8tGkh3tyMHRvXWRerYaO94An37c6wmnb
         Njk3SXYEEwDfIezX8qCqmC/yLGEmCa53lyYGCfZnH1WQ9UXl0ecPhp4PeRjOva9Buvqx
         OwOw==
X-Forwarded-Encrypted: i=1; AL+hErGxFUg3RNnuGxWLMkgsYuGaDREh2qb/z9gJmtaZj9Hhk82GOGsY/4ZshPW6xATWyseHjVRjS829z2k=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgU62eHwl2j5YbNiT60u2S3O0HJ9/iNK7oJ9O2JaJMhYoaU1ww
	MqvT4vozYd5zRTbgGS+106M82kKxMUjGig0uMf5pXNzA/d8GrOfEMM0eNK6tzVdolPw5GTjV6uI
	eCrydTB6Pc304nSeWNc7Xueh2UansR24j/XrusYvMlBcdB+wILSSVwcEX1HIUTqrN1Otp
X-Gm-Gg: AZFdTZcG9ZuIgXDsKXKoLBnMt5Ehk115B1h+iBdXGgvKM7Exx4akzLSvNoG0Lllb9iU
	BfT8x+jhv2FdLswYfXCgJnBvr7LNMIxj8VHl9ZYR1hf/S2yMWD2LLaeZjL5KI+s0mact9znhYWa
	xXsWL9jCQfkM+3dItqJsENnuQUHxkiSM9LjsmDTRzO1xI6K0r5XKz7+2ZaylAwdO3RNfboNLWx1
	v9pPqHU6mwOX7vChZqLxU8/+8z+/7ZpLmXQgmYT7obZdpsiOyZ7F2YxtJ53ihPkL9LBh3EJoOB6
	YpD/fM9yZWnz2fu8KAbJGcJS8qN2SguV0mvd5YrMYBatzoqJHb7F6FVkvEZ8ucsdk2H8EDMU+ip
	vv3FOgWUWpvlGQ4000Z/OgFokDHnUah15HVntjBHekjj7XYjVk9nK14KsrFXBmU53KpWnaoT/4K
	fOBMo45J8IUBGDaQc0Ca98teglGtO+rvdKIbS/fSJBZPa8o01dO9qQmtrLsV4uxv33jBKgpA2c
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2681066137.1.1797602600082;
        Fri, 18 Dec 2026 06:03:20 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7d0:b125:79b2 with SMTP id ada2fe7eead31-7dd6c084718mr2680988137.1.1797602599115;
        Fri, 18 Dec 2026 06:03:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f204fsm2424369e87.14.2026.12.18.06.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:03:18 -0800 (PST)
Date: Fri, 18 Dec 2026 16:03:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
        neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
Message-ID: <hicyum2l4nmdqgi4jhur7kwwp3fvoyjdj46s2sinqbohrhjigb@nixi7i66evby>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
 <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX/Sp2e6oW4D+F
 mXIs5AQgGvUlLjiL3HCz2e6haXB+Yc/xJ3lFIYZq3Q3FDcH9V9sT5RpgxaHiAvKRyd01ofx+Ot4
 Ngx1V7m9GoSRePo4qpE88/Q7YgVDV7s=
X-Proofpoint-GUID: ICT7GWrXpBhuldC1zO2qEBfQJta6JAR-
X-Proofpoint-ORIG-GUID: ICT7GWrXpBhuldC1zO2qEBfQJta6JAR-
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b253d29 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L08H_ryFlcvnD9dysYQA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXwqWzBhCn0EF3
 VWrXRYkYdrBJBcP5uRNm6G9FVnQVgW02pvY0SFpcgD5ta+NHViLzTc9pMw3r2p00J3Zwfkf3dQ1
 kglnVo+TRNC3rAwFPeirNJ41uiMEt10iABQtLmOPDQs5Qd05qKvqT2R+fSjBNl9epA44EB8xHfk
 rZp/0aZ/AK62wxKj076l/2o5SBT0YpfwTFegxMCFebdhZ3AeLexyxBaWtg/kSD2ke+57G7DOjQQ
 ff8lJuekFxZ1p10Pk6KkC9V+qmh+UfriA4jkfDPe7jl4x1bKAkPHzbkXZ+lL0hZcTMJ+TvcK941
 hfYXrrBuwFFJj0BmNP/nhh5wt2UkKY79ZEBJhTv4w2kJOx4ow5dEccsp5UC2wY6GXl8LNH1AyLv
 u8IvgxbTeSDdXQbOKOqFCi9P+bcjNPN0zXu73wqKQfP/hQi14xpjrGUE9Fsk+BhEOAZlZ93QIKV
 ehoVIBNyeeSejWzFJVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060322_105757_A88F0A31 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:55:26PM +0530, Nabige Aala wrote:
> 
> On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
> >    in commit log
> > --
> > 
> > commit bce373502b4fdc78ed508e2029c78b12507c0e67
> > Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
> > 
> > dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
> > 
> > This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> > devicetree binding.
> > 
> > > Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
> > > differences against SM8750 (v12.0):
> > >   - Added additional DSPP blocks
> > >   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
> > >   - Added one more DP
> > [Severity: Low]
> > Is the SM8750 interface comparison accurate?
> > 
> > sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> > only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> > remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> > INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
> As per the Pakala DPU block diagram, INTF_5 is present.

Which means you have a catalog file to fix.

> > 

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
