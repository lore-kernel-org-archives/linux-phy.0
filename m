Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670D5606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 22:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aoofIhQE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U59pJJrk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j9IsqFmQTqlsuJPv2egC+o2CG5fcIBe/Q74QnNLFVng=; b=aoofIhQEKc3wP4oV3jDJyJZYH5
	6l+gkocGqjGhHDil8KwlG8k88XuYC2jpTLqX/vuV1lyRXdLGYnhVQ6dS136sRFido4OpgTpJ1t8fJ
	HxlghVxgcks+JV1dAiNjNxA39BpRhrUNJZs/VmsxeQbU3BqK031BMVi8mBeQJUscpLCLyDC15+CC/
	gT+lmgdq54iaXhcIdiheYAVbxlLFg3mIKkfQgDjaI90Hht/XYvnKjxt5NDMhrUMHcDHN5Jb9kRNqd
	UWanZprhYSl7Ht28xbYNd2RTtGawrJupigCdfDZp5DEDX23Bxrk96e2V5jKFb5eMqb+lcUqMCUwVI
	+rY5jFVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVeo-00000003i2H-2pL6;
	Sat, 12 Dec 2026 22:33:34 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVel-00000003i1w-3vOG
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 22:33:33 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f020d0169eso10197705ad.0
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 14:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114810; x=1797719610; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3z9gPO7JTNZ8vS9dR0V6mdRNy7kRnjliTSGfR6mqQgQ=;
        b=U59pJJrkqt4skppBNq78NnIXzZLWS3ALwfo/DsuHFUVQCVcwN5V34B+V3Z0nae8q+F
         DJjN9+y2gR4cOWksU2SCyiMteBRRk4as/Vp/WKGBMQbt0N9KyuALLUD4Qa/4vfDGTgSz
         AxrKNQ8QQDPUHVO67WBivRHdkEJJygY4FHJfN9H5Hcj3OUnbk4jLnyoZZ368c5Ann+aj
         SZ32YDOaeS2wCWflJF+TLuL/cpT6ZMh1yZQhz05RueVgjdQP7sJYE++oCIeZZZ84i3E9
         vVnNTb32/6lxbaW8k6a09Fe3LAOJqntSRiINvgMks8vKWh/pNRr2rZU9NsG1Vr0cyueM
         pm5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114810; x=1797719610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3z9gPO7JTNZ8vS9dR0V6mdRNy7kRnjliTSGfR6mqQgQ=;
        b=ytCChrDyzRoJuNkl1qy8F/3NaGUFGRyO6ESVEkVD0JZ+uXdaGnL2Wf9zye7PD7S9Qi
         18gj+u4FGgoXDLsTP49W/SJOQMABc6jaWmRobOcCvZX2GOJdyJRtkDPKGuyS84qGfGRa
         G69dIR47g+BZBv7VTcNYKXku6VXnYVL3PbZUzdlKmDOoh9qCMCVZW68CWvzp2K8CGf2G
         l5yBrh6/36R7QTth+dQikQhC0/UFbiJmUH/q49mlbjVh4I/2vypu4Ag1gpcMBBocEG6N
         s22T+rZ3gIfmpIHVIdKpKmeo8EI9esdc/uaLJLXzvKHOh0YbHDIga4EolxPL2mPJPOVg
         8P0Q==
X-Forwarded-Encrypted: i=1; AL+hErHcE3sOsMY6TDm4O7CyETBM5f8Cj5WgQr5S0XtZAUDLgIDDncNNLwdxO9DjQkhxx/PO5CzylJnZ3Bo=@lists.infradead.org
X-Gm-Message-State: AB4q+uHVQOCdpw91uO/QdxeV1JNTdmKmQrTV0VQ0HZ9WQvmOZaMa472n
	zCU6r/cUMd15BhwOnkReaFMnF0EtVNwSvr/tW7DwJEeK7rgs+pL5+tA=
X-Gm-Gg: AZFdTZeS1aHjGigvtM5eoMF2OrTtY8rm2Ovy1DpuJa/NfmPPeE2Pf8ASKJVpdD/fXYN
	KmJzol5eHbl6NkjCF7OwzQnuooBCSqE2iLoeLkaXcTmOW9T0tUg1NZo1truAXmAkeACsMSp+eiX
	gGXzGqrXC5fk468gatLgQnpxtgDLSS7blSKs+u17jxxEyUid7qk6RVsOWjS+PDTrCtUKQoe1BZy
	r4ivLFWIbw9uXUJ41esJQTIHUH8ToYVIf2ICGg3Qv4HqIKQEjBNKHcZtYuwLWqnaZbk0kHY0FT/
	ER7ypB5CdnszehEAv7MPKgRZ4KS+QPvlvqxw8lfQgt7YCx57zNNHPGfDMzcb0yhZpwobT8sJjWs
	5MFj6wkji1NNtIqKOaPEJ90TysFsSI/Uj+uSQUjNb4FQVcoriLHWeg3nfRa7IzgfgN9dnYGSt0U
	bQ72VqrtAIPaCC4tSTERT5pYPavE0ELF6MAGKtjD9dCkvLz1DqEXHDQOzQ+5X2k64yMtTVNkqDl
	s6T2RbyZ6Cful5TmBi8IhpII89ZSxs/PDrEJ9sBWAuixBBnc4llNoau7bmI61d3I+mmyctigthk
	9Tv2XfDbj63DG8aCPfxa7T2xYX0HI4pK1WC2iMJQUvTuA8f0TPQjQI8gLc+1lWYtB47/
X-Received: by 2002:a17:902:dace:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f4a91f1e82mr16346445ad.5.1797114810460;
        Sat, 12 Dec 2026 14:33:30 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm8833675ad.3.2026.12.12.14.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:33:29 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Christian Cortner <ccortner@gmail.com>,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Date: Sat, 12 Dec 2026 14:33:26 -0800
Message-ID: <20261212223326.1146244-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_143331_980222_BAE80954 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:57:25PM -0600, Bjorn Andersson wrote:
> Update the driver to match the documentation (and Windows driver for the
> 1.62Gbps PLL settings), to get past the link training on lower
> resolution monitors.

v2 trains reliably on an ASUS Zenbook A16 (UX3607OA), internal panel at
HBR2 x4, 24 bpp. Both patches as posted, on v7.4-rc5 with out-of-tree
Glymur platform/board patches and a local msm/dp patch that retries eDP
training and logs each failed attempt.

Link enables with at least one failed training attempt, over console
blank/unblank cycles and warm reboots:

  v2:                                 0 of 500 enables, 0 of 20 boots
  v2 + four firmware register values: 0 of 500 enables, 0 of 20 boots

The four are those of Christian's five end-of-power-on values that v2
doesn't already write. They made no difference here, so I'm dropping
them. For comparison, v1 without the five values failed on 30 of 400
enables and 8 of 61 boots, but that was on v7.4-rc1 with fbdev
blank/unblank; I didn't re-run v1 without them on v7.4-rc5.

Other rates and lane counts, external DP and suspend/resume were not
tested.

Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)

AI coding assistants helped run these tests and draft this reply; the
results are from the hardware runs.

Thanks,
Burke

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
