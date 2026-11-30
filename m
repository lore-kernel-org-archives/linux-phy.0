Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CAF606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDhTB7CF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSVLi/bp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YDeBBXeJvd8S7t7LQEEhEO7+0xSdX990IVb8aoPk9Nk=; b=iDhTB7CFTkEegogbcpvLJdQCaR
	HgYeQtbqOZN3z1XQC/7xpuUVxCx4GSg8awlArH+NTuCfJXkvSQRkaN6J1fZ+Xx1Z1vTvjFoMihCBj
	WspbC1MR+C3YNiHDVs35Aa8dbaThFXLxfbTZoaOwQYgmC+nP1662Fz0Q8nMYE/DFOOUroDB5WzoDe
	Uz1YtzykNK14+gSBduYWaschdZfv8q5gfwHiWXwnuX1PoMC9/fLANaKqkZt4calmYVKnyLn1PJWTE
	Jrvux98Hd/nCtTMgKJCXR4+SKZO14Io8L4hkRw3kIYfWTLEfzd3uPLWx4Ezb0uPqtkIi1dDsD3t5j
	13agniCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXylN-00000004AQF-2TrE;
	Mon, 30 Nov 2026 10:37:37 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXylK-00000004ANa-13GW
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 10:37:36 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso94638945e9.0
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=RSVLi/bpo0rxvhtD6tiEKnD4AuHuJcYYBBc6m1MFh8mG3DLfR2GEFfgYJPelsKSz8i
         Tca1cN+jTn6/5+1pQPdG6J1SVQjyEG86FWa6T1PuFnCiSO2s+wJXhFvtXNaOB2qMUNUi
         f4I+46oN9hmr9w8Wv/GC3YIzOTV6F5bdXKzqK2/BEaRlzOhktycv8P7Wr0tOClT9sm/k
         cnK4LqASD5GoVidkt5WkKz2FmKTbab/ufQr6RVbWh7oFfTwzFo+smn4+D6+474s/ueng
         2f2U/QLEJiVZScSfkBqPSHU89H2R4YK1mqtAvfI0VvmWOnN0t6OhPyJ1gdBHCtioJTyl
         z30A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=bjKIKgdwYJFfUgsW5seKEWiqxjgDwhjyNSEJBzsS/8GXRIWdLksbZVmHmdFXXCysgC
         Pke59FF0e5RgyKzDAZqQhYtVUH+zX6YYowFS47+uXC5hnBuVmbwInRWasIeF7y9WzAqG
         Sg60pyGB8vWpZW3FmwLdZynVFSaUnLAhrcXGJgeQUIxI7uBBIdfFPNV95hVtr6nwPl3b
         LQH1RQXpLqiAkJLSztUJC1f7CtefcQnbSVfM7jSDvGrNb9vGjJqIobzkmZFJkiZDj7YW
         MAvNntbAW+yqnM6QDoXcrLllYF1OaJ1QJ0oCJs0OU+0I1rsnmw7zQR0IyVDLRjuWPsSt
         A2DQ==
X-Forwarded-Encrypted: i=1; AL+hErGcr9UY3SSmJQu/qxZJniaDPgPeDoGQiprjIgsojKcaEX887+D9tCRsYfeqBFbN5E9NYhqvUDcPnaQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z/mYvC5Z9/JJdJFlMAUiWMS7oc2TFIrmWupOuTSowL1jnKI8qNX
	326PZ9Bh0sqFBByLCdgrsEh01wFG/+rq/UIOwK7BGPK8m0SffZRtlz0G
X-Gm-Gg: AZFdTZeN0LL0LSS5KAeqUeJ/rm8/iULIBs19Jn5igRJpmkfkim2UvtXMPBPHXcmVgDM
	W0pstvWKkSjFpSZnAGgh05T9QI7iGWa8R2ckSwV+aXqdNQKl3uTzlYiOVzy5uB9cntBjrrQo93V
	p4oqPK/qPnKK8W5Zc1X1yV7T+ED3+9PaOlHPEQp8FC0gTp8lBObGKGYZC643C5FyI2ZOlqB21Mz
	agJff6iIA3R5XU2HbHlV1P7Sd/35go0vAeiU7WfkWrXtKALYx7yx155ACxC8ig5avc9MFoRPiDO
	fHQF2/GHQ1vqNoOi7npSBuVnWFuFwoP6L2cMfEfbSvD4Sg9aV8PJlKRUa/5nSlJ8OT7XYSqByc0
	TM0/e6O1/T6JAuXjWoOMYruPk+a3ivozvunpzRVmCa6iGJ/CJe8HTEBx9vKdXoktXo8f/2fQpC2
	2o48TTlyH112+DIZMb+twvmc+mJKwWB8mx6qhN0GifU1d432rPrq0y2GmtE6uB8JbKkn6p9kaf+
	HMeb5WPC6zUTtrkKaEcGrwf8pUYzMlscj3FJYYfMtGkeBjUGNNV+V+t3U7x93cBPn7hLM4qoJI/
	BezUikeVlAjbxFCCW6AUpjWIz98=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023734_301181_3397D43E 
X-CRM114-Status: GOOD (  11.33  )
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
