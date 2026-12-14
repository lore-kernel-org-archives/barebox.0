Delivery-date: Mon, 14 Dec 2026 15:17:02 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6rO-001ueY-0o
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:17:02 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BA2F82021DB
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:17:01 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=pcbkVcrO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AaQoLP7Z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257822;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=fNMlWq4+40qVBqromhVDWMFNvV00IqO/qw7+CesCppw=;
	b=e/B294lH6IuxzlzBpNS+DwasxVndL4E+KxNw4wmxEgb7sprXkt8ZYzFYTaBIV/yEh84Oxe
	LEH21nSmsmGV0Nnp0j22Hmmf5RYt7E5O8SkMBj5TIilfAwqrM87Y56EHn4rjegtesxqVI/
	IPCQ4xG8hhGB6ukjJB04jdDqC0jSVQPn78eFzo2QmTj2lKVnnExd/8VpZ0O1t8zo0mna6R
	7EBEnGlkJUEUCNe1t6HvcO/JMD3VgLZhRujwl0pM2CG/TRYnWjH628IrPx9XMxa4fbMvoB
	qNJnHEXPKk1Gb+I2JE+jXMW/zPTmMbfP4p1k6jg4U92WB/l12fYYqepGuSbQww==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=pcbkVcrO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AaQoLP7Z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257822; a=rsa-sha256;
	cv=none;
	b=EZxXI9IcU32EjnEVLaky4i8on0uKmBtLYjt6if8ifV/JK5vamoJFjOiUr6YU7zD0ADXDBt
	EU4A9tKVoDMlSTlAyGar8YmhfgxO5Vkz43IMEzKLVFmL0iVQ7jIvGqATJleiV8DiiJ9RF3
	036rzkA8ONZxNS8MSFi5j24vV9kaDO2TxfWtzLodXE4RG+dS/9Bcn40vt22etIXtCrrP1B
	mMubK3Klxxy2/uABqz7d0w/V8KkScHbM6uSYF3Hlmm1gIb81XN1uiZj/NahlBkUlzhGHbG
	QFSFXIWzZFxhnv/MEUN+kFIfb7hp5DfYkj/+dQ+klj0LjHf97X2delcG8aGTnA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fNMlWq4+40qVBqromhVDWMFNvV00IqO/qw7+CesCppw=; b=pcbkVcrO0MDF3dvb1Y9wBVbb4n
	zoo2/BPfWkJatm9sQLWmWpQkbytLwg4Jh89+HAzKG1czFuwPQx86CdtEsIeH7KBbX+WLfDdf7AET9
	6i5qvvjBF/0hYz+QOLng2UhwBnvXRGlMtgvg05zJuvS3yDzPrkD6JMl5JDuTkyzFQBBrftoG5JnAA
	eOjY5m8nnu+eX+Z+79iGS6cvRnpfpLzwax67p01Ps3veC1Sn0Fnal0xwHI2HCY6+dok62ctqQj2ud
	HwY5pbkjXO3a2PABDTjgfV+DiLTt+sX99rCezgP4c8dC/arDqHvK+pmtxDkWSggjx+GJMcoH+5RrF
	6rRNNTQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qV-00000007nMO-02Iz;
	Mon, 14 Dec 2026 14:16:07 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qT-00000007nLb-0vY7
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:06 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27085515e9.0
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257763; x=1797862563; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNMlWq4+40qVBqromhVDWMFNvV00IqO/qw7+CesCppw=;
        b=AaQoLP7ZWhYFfN5KBslpnDcyd8zdQTArtSI8VZRrfckqxMGfVRucEZAHMxzye1710j
         D/fiZ+Rn3Ug9qPlMaY7zR/y4YFprZqZ2/3baaEo6e8KJSMyV6q1Roud3MjNFmJqUfc6E
         Lo1zj/feH5L6dju4jRLk1Ht/wIU9Hexz4QiEg9RMriURy7GxXbojQirP2mppbqOaZDht
         nzqtWQIxUZR/LzzRDXm64kiBHf9EErs9iazCIFl3yaCHDxxfne7UciYTgHX9ZVRNICyV
         nFJW2nZO144e8a3OwsnZKczq/iO6QB+JTqzACmc1bt5RzqfPO5gRw/HW0qvnFDyvKMg3
         Q2ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257763; x=1797862563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNMlWq4+40qVBqromhVDWMFNvV00IqO/qw7+CesCppw=;
        b=bTuTc6SdiTqcnvXx98hXASmhrrVC73fB5c5qNv/kpmbrzkxEiXKPQDhh0EVvlRrww/
         koaPLhPJ1fkjmc4Pyo4fJpa3TamkREZQpuW+u2Ys8/Pxs8idsbB+/uDwp3oC+RBBkRin
         aptOzsPEz9ugvNf64exRs+VNvh1cvEY8j+mTFD6vI8SHnl2HHBF02mDkHZ+rOJguNImZ
         cbSMWVbVlqx/pdnCIEKsGe73P5ABPM/KLWpkixOGxA2BIb0eA2MovsBwsoUZ0NOB8D9h
         +bGic8jQ3+nDDuzaK04v76Az92bxb1YdDQuip6gxtwxFPuGfuGonvQe7drrNtWYKi9vx
         MIjQ==
X-Gm-Message-State: APuU4Z8jOKw9WR1585vtGy7k4sKmq8KSC1xcyA0Cwfp2cZruqIrUXJ3+
	vGFmIyFmli9/ZnAOy/RuO7qebpKt7cMTuZqKvyy25YvtnGlySm59Qhcwhn7o2hA+aaM=
X-Gm-Gg: AZFdTZeanv35BlbGoDde6HHL8zy6iy/zbR4vaBoXU1QSWsia1z4/iKW+4TTIQmB7V+R
	Wl1b56SMLZAsihoHR87Re628Iq6o3zZQtutBzeXk+orR49+B0ixMXGGa6xug9rS9c6NiSZoJp4J
	bWbNYE+kkngu5D8RimUPCGQ+zeJW2BvOO3K4y9YP/3tIj2BmfR4Tp4kuWiQwmfbFzOUUThU6vXJ
	oOrhB9xcAUWBRI9m0S8BjruVLF5ED+lNHCuvRFLvczTpQ+1lNSugKnUmijUbkN0v1ABosMjlD8S
	zIDDARD3IRyRW+Lc5B53GM++xPAjdROEGUSvdqwkhqtkO/1xaBG3Unw2I4TPeUOSlWyNUXi2t05
	Xv7v/a/WQqrGb9Tjp92clyKOrBWO7cDDCgU6O8P7J75cZkCrSV0VojvtB9XrXUzn1yJEGWGhbuz
	eWdZdsITn6qOb3LMMMk/Xvnlw2aSERVxoLBcegSNtqeZ4oL175++YsqyddALHdnGHgLJOKeeBaX
	AaHzRhvpoWuJQgJpljJLcN28iBcHbtxkVjViJ0t2gCk9QfH/y0RRysaV6FW9DjScz5J7uHzJoqq
	hvfb+kEINflEPJlD6wmyXtyykktEIYy0JccKiDRcPraV0aEzVrGFHw724wvs3M61eSJhmw==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr112515485e9.18.1797257763498;
        Mon, 14 Dec 2026 06:16:03 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:02 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/8] misc fixes for nvmem, images, base and soc
Date: Mon, 14 Dec 2026 17:15:50 +0300
Message-ID: <20261214141558.395767-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061605_278884_A026DE39 
X-CRM114-Status: GOOD (  10.93  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Eight independent fixes collected from randconfig builds and
    review: 1. of: overlay: check for FIT support before using bootm state of_overlay_global_fixup_fit()
    calls bootm_get_verify_mode() before the IS_ENABLED(CONFIG_FITIMAGE) check,
    so the call is emitted even wit [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32e listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: BA2F82021DB
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32e:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: qqjy4hjzepoejsssn6ziy7fcmp9g7967

Eight independent fixes collected from randconfig builds and review:

1. of: overlay: check for FIT support before using bootm state
   of_overlay_global_fixup_fit() calls bootm_get_verify_mode() before the
   IS_ENABLED(CONFIG_FITIMAGE) check, so the call is emitted even with
   neither FITIMAGE nor BOOTM. Move it below the check.

2. nvme: make the queue depth constant
   io_queue_depth is only ever read, make it const. In Linux it is a
   module parameter, barebox has no such knob.

3. bootargs: guard rootwait helper on ROOTWAIT_BOOTARG
   linux_bootargs_append_rootwait() formats linux_rootwait_secs from
   common/bootm.c but is compiled whenever FLEXIBLE_BOOTARGS is set.
   Flexible bootargs without bootm fail to link; gate it on
   CONFIG_ROOTWAIT_BOOTARG and provide a no-op stub otherwise.

4. nvmem: consumer: fix the disabled stub of nvmem_cell_read()
   The stub returns char * while the real function returns void *.

5. images: fix FIT image clean-up and drop dead targets line
   The clean-up list did not match what the FIT rule creates, and a
   targets line referred to a variable that does not exist.

6. base: fix help text indentation in Kconfig
   The DEEP_PROBE_DEFAULT help text mixes spaces with tabs.

7. soc: fix the error handling in soc_device_register() and its caller
   soc_device_register() returns NULL before the bus is registered and
   the caller converts the result with PTR_ERR() without checking
   IS_ERR() first, so a successful registration returns a positive error.

8. soc: document why the soc_device is freed in soc_device_unregister()
   The kfree() looks like a double free next to Linux, but put_device()
   is a no-op and nothing else frees the allocation. Document that.

Tested with multi_v7_defconfig, imx_v8_defconfig, efi_defconfig and
sandbox_defconfig.

Alexander Shiyan (8):
  of: overlay: check for FIT support before using bootm state
  nvme: make the queue depth constant
  bootargs: guard rootwait helper on ROOTWAIT_BOOTARG
  nvmem: consumer: make the disabled stub of nvmem_cell_read() return
    void *
  images: fix FIT image clean-up and drop dead targets line
  base: fix help text indentation in Kconfig
  soc: fix the error handling in soc_device_register() and its caller
  soc: document why the soc_device is freed in soc_device_unregister()

 common/bootargs.c              |  2 ++
 drivers/base/Kconfig           | 32 ++++++++++++++++----------------
 drivers/base/soc.c             | 22 ++++++++++++++++++----
 drivers/nvme/host/pci.c        |  2 +-
 drivers/of/overlay.c           |  4 +++-
 images/Makefile                |  3 +--
 include/bootargs.h             |  5 ++++-
 include/linux/nvmem-consumer.h |  2 +-
 8 files changed, 46 insertions(+), 26 deletions(-)


