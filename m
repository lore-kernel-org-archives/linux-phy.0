Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB663606A32C
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 07:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RN5SAwfF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYMeSfce;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bnzbMDQb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DxK9SdrA/yLXCLh3RlCDXDcOf++4Vdqscv/jSyP2H6E=; b=RN5SAwfFDM266kahqiAR3BIg67
	7SKnggxiXyJLD5+5UO408aPvbm5CrxwY2vBMWi9oHMbZXLg4W25TRp5QZsdfsTe/1+KpL5kaqR0DF
	zVcxCszQWu2vrDhMjKesLTE8Dsm2K6pfG5/jchVNA182gnCPCyRhvV25ZS9md0kOnl5URYAG823gR
	wpLF9VGfUEMSqyrj+y7xJGmYAO+zcVqVL8WLwa0TbzXTLS7CAZctFBZMkKS7/k0nG0BvgOjKuA/Oe
	BfWSx2cEX0zcCJ+VFehSywpk6sffK0a8YzJBiInUabIdeQV3ISWJ81K2Eh79IbCA8m3nZ5LAoWko2
	KFSMbfpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMnf-00000009mXd-24wN;
	Tue, 15 Dec 2026 07:18:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMnd-00000009mXF-06D5
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 07:18:14 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDot2932265
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 07:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qljhdCTfnm28pS89IJdtbz
	PwzheCBbwfujV9lsYLEo8=; b=ZYMeSfce1/W+NnqNr+1fHKYh+p9XHIuDQJ3GmQ
	Cot60Ac2YbBxU9OiHgtGe9/RWwgHp6+V+nKeOvl4YQXsbwvh3HxMHVuDQDoo2iIC
	K6lv84n89TkXqZ1sFZlzBQ5N8EIGqT0kZ13MlOQV/TuskLJsrqOzdbn29RRfIwMb
	e/GPQXd/r9jsRCXB85p3S6xQvKJxLxTuaXn/9ALHymbgHvgfaPS5RjgzD2zhi8sj
	EQiFsb6yAlsTBszEx5s2GJg1TcTT83jPKNZK6EtsGiWJjbfyGz0jFNIA7KnpPio6
	akCYL6Mo1/XdZaylIiJakkreGcUBpB/A/O5lh8gRmSuxCmqw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50swr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 07:18:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso430645b3a.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 23:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797319090; x=1797923890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
        b=bnzbMDQbyxcHrLdJT5uiEYF0dgsjGZZLYNJ3zJU2gg2fQvJBuPTrWYTxAOzUcNn9y8
         TrSG6tFKqtUVAs8evGLYISWHmqbt8cBMUASbXhAuOh1naXx2428OBMd8I06PwioLSjLX
         vvB7H6yhXLPK9ZLcFD8m/w2Vim+8Ij5X39LtUG4OyEfmUEWxUXV8YEKhmByLVkKT3+S3
         pQ0UIZBep8YL8wlJq4RsZcyX/ggp33Eo0QDjLq28morzQswuC7wzE74Qm52oDwXMUknY
         89NwydM2nJcbGK7QZDTa8qDH58YOivZpOYmEFvJhc2SBCalbmKhKi+ODNKu5U0lji20N
         1ttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319090; x=1797923890;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
        b=NniaS8dfMYLeEVghRvQbLYtnFbcuoKaG0bMfIH79roXjjqk41vugIuPtg8hclj6kKD
         Vuh7Y92uZFwyKTi8V5Db6Th1jlI1mBWDHBSsbDQy4NNgB87fs3YnU0DwDMG/n2Y89yJL
         85ni/y0OPm8N/S6oyC64NKboAxHlMMhb0geM7DyXJOF41O2Hj3V/zTaYlwir2OI7bjSs
         vPiR6KYveG8mvPGf4/CxnHZd8c7dgetf1XJ7uvLh7kHENoQAUnt3qBGhpzF0EP0AJT+E
         oOx72LgmNvrO6gtmaLnt+isEDlCHcUUOGz2z4qH4dk+mO18d8LqsbtMHpbh1/5PpK8ip
         E11Q==
X-Forwarded-Encrypted: i=1; AL+hErHiyYq67DbUQbHLC1oZo+TFHTtdFjc2DOQw61HJxKnZxUqjsubQszVFtdwwGGDibDNYlB5H8crpf6I=@lists.infradead.org
X-Gm-Message-State: AB4q+uEUrWiRLMa8iW8JJu8kbnQ9Pna0CLfILDr5/kexU1oGxci03zqF
	plVx0gh/hsIwoJ9Z4YixJrlibkT9Jk9ol39jS9jnGdjJNNND4uSRJhjUyaP+29M6faksHsM9pxm
	SZSXAvDhPSOZ1FJFfkrA6tg73iWJRvkVMxHxgYmm47gdJaIQ6X5DD+CneBpRCdn0POpYf
X-Gm-Gg: AZFdTZdJkVkrl5ahm+DNSta1GQtVOxiluynZLan+FsL/M8akF4esx/t8JGaT/3rBFxH
	wpe5kb/4hYmQ3BTAettvlmCbUMRDFV6Iok1Kiuk6gx60B3uUdkRB5KM79iKaPfGS3RrL23dCzFh
	tibczysYz3x7GUrwIb9hL10v19FUxcEWB4ovbY3dGiSljdkrxCoQzMKq1tKpyIb/eFjkF+anMJb
	C6JBbLfebasbcxuYmJRmP5A85rSsL6eiydZ3mltonc+Q58p2hwSxUlDPghPw+M6ZIABjAMbKUx3
	iPlioxTks+0qXsX26NJQeCXDPpHWdLPyEfZODgwpz6v6thNd53nEGDBUHSIn1iZFV6vc6g1CfM8
	haUEzzxmVMkcgYqhADWdsu5MYy+YhyCKX+iMnP3dscoex623PV2AB2dJJqoC9eQKtE5HlAOVrC2
	7PpST/t4lPog==
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8e9ea1de553mr6313746b3a.21.1797319089975;
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8e9ea1de553mr6313729b3a.21.1797319089449;
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
Received: from hu-vnama-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm1010765b3a.25.2026.12.14.23.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
From: naidu nama <naidu.nama@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch
Cc: naidu nama <naidu.nama@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, quic_riteshk@quicinc.com,
        quic_vproddut@quicinc.com, quic_mkuntuma@quicinc.com,
        mahadevan.p@oss.qualcomm.com, saurabh.anand@oss.qualcomm.com,
        yongxing.mou@oss.qualcomm.com
Subject: [PATCH v2] drm/msm/dp: Skip external DP detection when PHY is off
Date: Tue, 15 Dec 2026 12:47:52 +0530
Message-ID: <20261215071759.2700657-1-naidu.nama@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e9b3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3dK6nm-C9oRDsrl9up8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX7c+4DmQo0nsF
 awGspXxwMsPs4CV74779wkcLWQYDqCabrEEOyg+Y6GiTVID4Tq7pf7JsVi+bwyby1lzF9+Cc+lb
 bb7spdTb18BAxghA0KjH3pflpifas0t2udzqCmS8WZco2f2TG5OYq509Tkas0zj15Y+ktVpnyF8
 JHYLDc49O6q9FJW8GURfdNPOXzgeXPUbgQspp6UFgyB433N/7cYUYyggN1g30D1zAWMwQI/yi8X
 7JB9PdttwNQciHdHxbyYQfbTI9k5Ab10WLU76Z/x0fwZx8pB8feeAFxeESMtWK2EKC815V009WD
 CgyXoO2cDEIAVmLTqFelsTu8HwAtcD5FNhIxt+0EvRqC8oEJb6blPP/iqlPxTglTHwz685yFCOi
 ukSER5UxkSyRAKLlQBzGESD7dSOchjOV5ztuZytT8ReqOzf04f33y+tflxwvKKhaszb4g9A8i/e
 vAyIyc7k8xBkWtE4v2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX7LT+aalibQLY
 ZFE0+plhzBpz+r6H5uBxiCooHGCR4yGzBhU2O8R3KmFCwXogoYI9/Uurp52I2FTmiOn8jyWT4IF
 owe/NzEa+wKgzKllWpuTMaThFh596EQ=
X-Proofpoint-ORIG-GUID: ghqyYaBUPBqMxmnPCw-txjz_dX_F67BT
X-Proofpoint-GUID: ghqyYaBUPBqMxmnPCw-txjz_dX_F67BT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_231813_295300_94E6E52A 
X-CRM114-Status: GOOD (  15.37  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBjb25uZWN0ZWQgZXh0ZXJuYWwgRFAgc2luayBjYW4gYXNzZXJ0IElSUV9IUEQgd2hpbGUgdGhl
IGhvc3QgRFAgUEhZIGlzCnBvd2VyZWQgZG93biwgaW5jbHVkaW5nIGR1cmluZyBhIHJlc29sdXRp
b24gc3dpdGNoLCBzdXNwZW5kL3Jlc3VtZSwgb3IKVHlwZS1DIGFsdC1tb2RlIHRyYW5zaXRpb24u
IERSTSBtYXkgaW52b2tlIHRoZSBicmlkZ2UgZGV0ZWN0IGNhbGxiYWNrCndoaWxlIHRoZSBsaW5r
IGlzIGJlaW5nIHJlY29uZmlndXJlZC4KClRoZSBub3JtYWwgZGV0ZWN0IHBhdGggcnVudGltZS1y
ZXN1bWVzIHRoZSBEUCBjb250cm9sbGVyIGFuZCBwcm9iZXMgdGhlCnNpbmsgb3ZlciBBVVguIElm
IHRoZSBEUCBQSFkgYW5kIGl0cyBBVVggcGF0aCBhcmUgbm90IGluaXRpYWxpemVkLCB0aGUKY29u
dHJvbGxlciBtYXkgd2FpdCBmb3IgYW4gQVVYIGNvbXBsZXRpb24gdGhhdCBuZXZlciBhcnJpdmVz
LiBFYWNoCnRyYW5zYWN0aW9uIGlzIHJldHJpZWQsIHBvdGVudGlhbGx5IHRha2luZyBhcm91bmQg
MTYgc2Vjb25kcyB0byB0aW1lCm91dC4gQmVjYXVzZSBIUEQgcHJvY2Vzc2luZyBwZXJmb3JtcyB0
aGlzIEFVWCB3b3JrIHN5bmNocm9ub3VzbHksIHRoZQp0aW1lb3V0IGhvbGRzIHVwIGRpc3BsYXkg
cmVjb3ZlcnkgYW5kIGNhbiBkZWxheSB0aGUgZURQIHBhbmVsIGZyb20KbGlnaHRpbmcgdXAuCgpG
b3IgZXh0ZXJuYWwgRFAsIGNoZWNrIHRoZSBQSFkgc3RhdGUgYmVmb3JlIGVudGVyaW5nIHRoZSBy
dW50aW1lLVBNIGFuZApBVVggcHJvYmUgcGF0aC4gV2hlbiB0aGUgUEhZIGlzIG9mZiwgcmV0dXJu
IHRoZSBjYWNoZWQgcGx1Z2dlZCBzdGF0dXMKaW5zdGVhZC4gVGhpcyBhdm9pZHMgQVVYIGFjY2Vz
cyBiZWZvcmUgdGhlIFBIWSBpcyByZWFkeTsgbm9ybWFsIGxpbmsKcHJlcGFyYXRpb24gY2FuIGlu
aXRpYWxpemUgdGhlIFBIWSBiZWZvcmUgY29tbXVuaWNhdGluZyB3aXRoIHRoZSBzaW5rLgoKU2ln
bmVkLW9mZi1ieTogbmFpZHUgbmFtYSA8bmFpZHUubmFtYUBvc3MucXVhbGNvbW0uY29tPgotLS0K
Q2hhbmdlcyBpbiB2MjoKLSBVcGRhdGVkIHRoZSBjb21taXQgbWVzc2FnZQotIEFkZHJlc3NlZCB0
aGUgc2FzaGlrbyByZXZpZXcgY29tbWVudHMKLSBJZiB0aGUgZXh0ZXJuYWwgRFAgUEhZIGlzIG5v
dCBpbml0aWFsaXplZCwgZGV0ZWN0aW9uIHJldHVybnMgdGhlIGNhY2hlZCBwbHVnZ2VkIHN0YXR1
cyBpbW1lZGlhdGVseS4KLSBJdCB0aGVyZWZvcmUgYXZvaWRzIHJ1bnRpbWUtcmVzdW1pbmcgdGhl
IGNvbnRyb2xsZXIgb3IgYXR0ZW1wdGluZyBBVVgvRFBDRCByZWFkcyB3aGlsZSB0aGUgUEhZ4oCZ
cyBBVVggcGF0aCBtYXkgYmUgdW5hdmFpbGFibGUuCi0gTGluayB0byB2MTogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzFhMGI1ZDk1LTNkNDgtNDNiNy1hMGJlLTJmNzUyMmVhODM5ZkBvc3Mu
cXVhbGNvbW0uY29tLwoKIGRyaXZlcnMvZ3B1L2RybS9tc20vZHAvZHBfZGlzcGxheS5jIHwgMTgg
KysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tc20vZHAvZHBfZGlzcGxheS5jIGIvZHJpdmVycy9n
cHUvZHJtL21zbS9kcC9kcF9kaXNwbGF5LmMKaW5kZXggYzBjMTUwZTJjNTc1Li43MzY2OTFlZDY0
ZTMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9tc20vZHAvZHBfZGlzcGxheS5jCisrKyBi
L2RyaXZlcnMvZ3B1L2RybS9tc20vZHAvZHBfZGlzcGxheS5jCkBAIC01MTUsNiArNTE1LDE0IEBA
IHN0YXRpYyBpbnQgbXNtX2RwX2lycV9ocGRfaGFuZGxlKHN0cnVjdCBtc21fZHBfZGlzcGxheV9w
cml2YXRlICpkcCkKIAkJCWRwLT5tc21fZHBfZGlzcGxheS5jb25uZWN0b3JfdHlwZSwKIAkJCWRw
LT5saW5rLT5zaW5rX2NvdW50KTsKIAorCS8qIElSUV9IUEQgaGFuZGxpbmcgYWNjZXNzZXMgdGhl
IHNpbmsgb3ZlciBBVVg7IHJlcXVpcmUgYW4gYWN0aXZlIFBIWS4gKi8KKwlpZiAoIWRwLT5waHlf
aW5pdGlhbGl6ZWQpIHsKKwkJZHJtX2RiZ19kcChkcC0+ZHJtX2RldiwKKwkJCSJza2lwIElSUV9I
UEQ6IHBsdWdnZWQ9JWQgcGh5X2luaXRpYWxpemVkPSVkXG4iLAorCQkJZHAtPnBsdWdnZWQsIGRw
LT5waHlfaW5pdGlhbGl6ZWQpOworCQlyZXR1cm4gMDsKKwl9CisKIAkvKiBjaGVjayBmb3IgYW55
IHRlc3QgcmVxdWVzdCBpc3N1ZWQgYnkgc2luayAqLwogCXJjID0gbXNtX2RwX2xpbmtfcHJvY2Vz
c19yZXF1ZXN0KGRwLT5saW5rKTsKIAlpZiAoIXJjKSB7CkBAIC05MTIsNiArOTIwLDE2IEBAIGVu
dW0gZHJtX2Nvbm5lY3Rvcl9zdGF0dXMgbXNtX2RwX2JyaWRnZV9kZXRlY3Qoc3RydWN0IGRybV9i
cmlkZ2UgKmJyaWRnZSwKIAlwcml2ID0gY29udGFpbmVyX29mKGRwLCBzdHJ1Y3QgbXNtX2RwX2Rp
c3BsYXlfcHJpdmF0ZSwgbXNtX2RwX2Rpc3BsYXkpOwogCiAJZ3VhcmQobXV0ZXgpKCZwcml2LT5w
bHVnZ2VkX2xvY2spOworCisJaWYgKCFkcC0+aXNfZWRwICYmICFwcml2LT5waHlfaW5pdGlhbGl6
ZWQpIHsKKwkJc3RhdHVzID0gcHJpdi0+cGx1Z2dlZCA/IGNvbm5lY3Rvcl9zdGF0dXNfY29ubmVj
dGVkIDoKKwkJCQkJY29ubmVjdG9yX3N0YXR1c19kaXNjb25uZWN0ZWQ7CisJCWRybV9kYmdfZHAo
ZHAtPmRybV9kZXYsCisJCQkiZGV0ZWN0IHNraXBwZWQ6IGV4dGVybmFsIERQIFBIWSBpcyBvZmYs
IHBsdWdnZWQ9JWRcbiIsCisJCQlwcml2LT5wbHVnZ2VkKTsKKwkJcmV0dXJuIHN0YXR1czsKKwl9
CisKIAlyZXQgPSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0KCZkcC0+cGRldi0+ZGV2KTsKIAlp
ZiAocmV0KSB7CiAJCURSTV9FUlJPUigiZmFpbGVkIHRvIHBtX3J1bnRpbWVfcmVzdW1lXG4iKTsK
LS0gCjIuNDMuMAoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
